//
//  Local.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//


struct Local: Identifiable, Codable, Hashable {
    let id: Int
    let nombre: String
    let direccion: String
    let ciudad: String
    let pais: String
    let telefono: Int
    let longitud: Double
    let latitud: Double
    let foto: String?
    let estado: Int
    let cantidad_usuarios: Int
    
    
    enum CodingKeys: String, CodingKey {
        case id = "id_local"
        case nombre, direccion, ciudad, pais, telefono, longitud, latitud, foto, estado, cantidad_usuarios
    }
}
