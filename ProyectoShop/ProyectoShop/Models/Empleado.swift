//
//  Empleado.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//


struct Empleado: Identifiable, Codable {
    let id: Int
    let nombres: String
    let usuario: String
    let correo: String
    let cargo: String
    let clave: String
    let foto: String

    
    enum CodingKeys: String, CodingKey {
        case id = "id_usuario"
        case nombres, usuario, correo, cargo, clave, foto
    }
}
