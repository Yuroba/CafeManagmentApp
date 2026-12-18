//
//  Categoria.swift
//  ProyectoShop
//
//  Created by user301697 on 9/27/26.
//


struct Categoria: Identifiable, Codable {
    let id: Int
    let nombre: String
    let descripcion: String
    let total: Int
    
    enum CodingKeys: String, CodingKey {
        case id = "id_categoria"
        case nombre, descripcion, total
    }
}
