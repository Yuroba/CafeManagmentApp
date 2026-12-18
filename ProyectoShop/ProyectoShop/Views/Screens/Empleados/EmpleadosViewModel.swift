//
//  EmpleadosViewModel.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//


import Foundation
@Observable
class EmpleadosViewModel {
    private(set) var estado: LoadState<[Empleado]> = .loading
    
    private let repository: EmpleadosRepository
    
    init(_repository: EmpleadosRepository = EmpleadosRepository()){
        self.repository = _repository
    }

    
    func getEmpleados() async {
        estado = .loading
        do{
            estado = .loaded(try await repository.listEmpleados())
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
        
    }
}
