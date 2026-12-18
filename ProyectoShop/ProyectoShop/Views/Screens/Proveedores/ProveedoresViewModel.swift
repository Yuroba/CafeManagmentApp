//
//  ProveedoresViewModel.swift
//  ProyectoShop
//
//  Created by user301697 on 12/11/26.
//
import Foundation
@Observable
class ProveedoresViewModel {
    var estaGrabando = false
    var errorMessage: String?
    private let repository: ProveedoresRepository
    init(_repository: ProveedoresRepository = ProveedoresRepository()){
        self.repository = _repository
    }
    private(set) var estado: LoadState<[Proveedor]> = .loading
    func getProveedores() async {
        estado = .loading
        do{
            estado = .loaded(try await repository.listProveedores())
        } catch {
            if Task.isCancelled { return }
            estado = .failed("Error al cargar los datos")
        }
    }
    func insertProveedores(ruc: String, empresa: String, contacto: String, telefono: String) async -> Bool {
        estaGrabando = true
        defer { estaGrabando = false }
        do {
            _ = try await ProveedoresRepository.insertarProveedor(ruc: ruc, empresa: empresa, contacto: contacto, telefono: telefono)
            await getProveedores()
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
    
    func updateProveedores(id: Int, ruc: String, empresa: String, contacto: String, telefono: String) async -> Bool {
        estaGrabando = true
        defer { estaGrabando = false }
        do {
            _ = try await ProveedoresRepository.actualizarProveedor(id: id, ruc: ruc, empresa: empresa, contacto: contacto, telefono: telefono)
            await getProveedores()
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
    func deleteProveedores(id: Int) async {
        do {
            _ = try await ProveedoresRepository.eliminarProveedor(id: id)
            await getProveedores()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    func enableProveedores(id: Int) async {
        do {
            _ = try await ProveedoresRepository.habilitarProveedor(id: id)
            await getProveedores()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
