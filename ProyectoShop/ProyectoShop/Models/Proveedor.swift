//
//  Proveedor.swift
//  ProyectoShop
//
//  Created by user301697 on 12/11/26.
//

struct Proveedor: Identifiable, Codable, Hashable {
    let id: Int
    let ruc: String
    let empresa: String
    let contacto: String
    let correo: String
    let telefono: String
    let direccion: String
    let ciudad: String
    let pais: String
    let tipo_producto: String
    let estado: Int
    
    enum CodingKeys: String, CodingKey {
        case id = "id_proveedor"
        case ruc, empresa, contacto, correo, telefono, direccion, ciudad, pais, tipo_producto, estado
    }
}
