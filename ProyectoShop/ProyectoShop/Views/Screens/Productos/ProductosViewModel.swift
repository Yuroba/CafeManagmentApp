//
//  ProductosViewModel.swift
//  ProyectoShop
//
//  Created by user301697 on 9/27/26.
//

import Foundation
@Observable
class ProductosViewModel {
    private(set) var estado: LoadState<[Producto]> = .loading
    
    private let repository: TiendaRepository
    
    init(_repository: TiendaRepository = TiendaRepository()){
        self.repository = _repository
    }
    
    func getProductos() async {
        estado = .loading
        do{
            estado = .loaded(try await repository.listProductos())
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
    }
    
    func getProductosByCategoria(idCategoria: Int) async {
        estado = .loading
        do{
            estado = .loaded(try await repository.fetchProductos(idCategoria: idCategoria))
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
    }
}
