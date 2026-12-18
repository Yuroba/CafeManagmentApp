//
//  ProveedoresViewModel.swift
//  ProyectoShop
//
//  Created by user301697 on 12/11/26.
//

struct ProveedoresRepository {
    func listProveedores() async throws -> [Proveedor] {
        try await ApiClient.get(AppConfig.Endpoints.PROVEEDORES)
    }
    
    static func insertarProveedor(ruc: String, empresa: String, contacto: String, telefono: String) async throws {
        try await ApiClient.postForm(AppConfig.Endpoints.PROVEEDORES_INSERT,
            params: ["ruc" : ruc, "empresa": empresa, "contacto": contacto, "telefono": telefono])
    }

    static func actualizarProveedor(id: Int, ruc: String, empresa: String, contacto: String, telefono: String) async throws {
        try await ApiClient.postForm(AppConfig.Endpoints.PROVEEDORES_UPDATE,
            params: ["idproveedor": "\(id)","ruc" : ruc, "empresa": empresa, "contacto": contacto, "telefono": telefono])
    }
    
    static func eliminarProveedor(id: Int) async throws {
        try await ApiClient.postForm(AppConfig.Endpoints.PROVEEDORES_DELETE,
            params: ["idproveedor": "\(id)"])
    }
    
    static func habilitarProveedor(id: Int) async throws {
        try await ApiClient.postForm(AppConfig.Endpoints.PROVEEDORES_ENABLE,
            params: ["idproveedor": "\(id)"])
    }
}
