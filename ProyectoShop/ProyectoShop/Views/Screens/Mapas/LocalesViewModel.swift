//
//  LocalesViewModel.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//


import Foundation
@Observable
class LocalesViewModel {
    private(set) var estado: LoadState<[Local]> = .loading
    
    private let repository: LocalRepository
    
    init(_repository: LocalRepository = LocalRepository()){
        self.repository = _repository
    }

    
    func getLocales() async {
        estado = .loading
        do{
            estado = .loaded(try await repository.listLocales())
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
        
    }
}
