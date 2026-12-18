//
//  ProductoDetalleViewModel.swift
//  ProyectoShop
//
//  Created by user301697 on 11/19/26.
//


import Foundation
@Observable
class ProductoDetalleViewModel {
    private(set) var estado: LoadState<[Producto]> = .loading
    
    private let repository: TiendaRepository
    
    init(_repository: TiendaRepository = TiendaRepository()){
        self.repository = _repository
    }

    
    func getProductoDetalle(idProducto: Int) async {
        estado = .loading
        do{
            estado = .loaded(try await repository.fetchProductoDetalle(idProducto: idProducto))
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
        
    }
}
