//
//  TiendaRepository.swift
//  ProyectoShop
//
//  Created by user301697 on 11/18/26.
//

import Foundation
struct TiendaRepository {
    static let shared = TiendaRepository()
    
    func listCategorias() async throws -> [Categoria] {
        try await ApiClient.get("categorias.php")
    }
    func listProductos() async throws -> [Producto] {
        try await ApiClient.get("productos.php")
    }
    
    func fetchProductos(idCategoria: Int) async throws -> [Producto] {
        var components = URLComponents(string: "productos.php")
        components?.queryItems = [
            URLQueryItem(name: "idcategoria", value: String(idCategoria))
        ]
        guard let path = components?.string else {
            throw URLError(.badURL)
        }
        return try await ApiClient.get(path)
    }
    
    func fetchProductoDetalle(idProducto: Int) async throws -> [Producto] {
        var components = URLComponents(string: "productos.php")
        components?.queryItems = [
            URLQueryItem(name: "idproducto", value: String(idProducto))
        ]
        guard let path = components?.string else {
            throw URLError(.badURL)
        }
        return try await ApiClient.get(path)
    }
}
