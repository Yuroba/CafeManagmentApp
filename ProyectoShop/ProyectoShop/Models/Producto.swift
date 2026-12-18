//
//  Producto.swift
//  ProyectoShop
//
//  Created by user301697 on 9/27/26.
//

struct Producto: Identifiable, Codable, Hashable {
    let id: Int
    let nombre: String
    let precio: String
    let descripcion: String?
    let stock: Int
    let foto: String?
    
    let categoria: String?
    let categoriadesc: String?
    let proveedor: String?
    let telefono: String?
    let correo: String?
    let estado: Int
    let promedio_estrellas: Float?
    let total_valoraciones: Int?
    let ruc: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "id_producto"
        case categoriadesc = "descripcion_categoria"
        case nombre, precio, foto, descripcion, stock, categoria, proveedor, telefono, correo, estado, ruc, promedio_estrellas, total_valoraciones
    }
}
