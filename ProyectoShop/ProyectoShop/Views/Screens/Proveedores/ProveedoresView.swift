//
//  ProveedoresView.swift
//  ProyectoShop
//
//  Created by user301697 on 12/11/26.
//

import SwiftUI

struct ProveedoresView: View {
    @State private var viewModel = ProveedoresViewModel()
    @State private var mostrarFormularioCrear: Bool = false
    @State private var proveedorEditar: Proveedor?
    @State private var proveedorEliminar: Proveedor?
    @State private var proveedorHabilitar: Proveedor?
    var body: some View {
        
        contenidoPrincipal
            
            .navigationTitle("Proveedores")
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button{
                        mostrarFormularioCrear = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $mostrarFormularioCrear) {
                ProveedorFormView{ruc, empresa, contacto, telefono in
                    await viewModel.insertProveedores(ruc: ruc, empresa: empresa, contacto: contacto, telefono: telefono)}
            }
            .sheet(item: $proveedorEditar){ proveedor in
                ProveedorFormView(proveedor: proveedor) { ruc, empresa, contacto, telefono in
                    await viewModel.updateProveedores(id: proveedor.id, ruc: ruc, empresa: empresa, contacto: contacto, telefono: telefono)}
            }
            .alert(
                "Eliminar Proveedor",
                isPresented: Binding(
                    get: { proveedorEliminar != nil },
                    set: { if !$0 {proveedorEliminar = nil}}
                ),
                presenting: proveedorEliminar
            ){ proveedor in
                Button("Cancelar", role: .cancel){
                    proveedorEliminar = nil
                }
                Button("Eliminar", role: .destructive){
                    Task {
                        await viewModel.deleteProveedores(id: proveedor.id)
                        proveedorEliminar = nil
                    }
                }
            } message: { proveedor in
                Text("¿Desea eliminar al proveedor \(proveedor.empresa)?")
            }
        
            .task{
                await viewModel.getProveedores()
            }
    }
    
    
    @ViewBuilder
    private var contenidoPrincipal: some View{
        switch viewModel.estado{
        case.loading:
            ProgressView("Cargando proveedores...").scaleEffect(1.5)
        case .failed(let mensaje):
            ContentUnavailableView("Error", systemImage: "exclamationmark.triangle",
                                   description: Text(mensaje))
        case .loaded(let proveedores): listaProveedores(proveedores: proveedores)
        }
    }
    
    private func listaProveedores(proveedores: [Proveedor]) -> some View{
        List(proveedores) { proveedor in
            ProveedoresCardView(proveedor: proveedor)
                .swipeActions(edge: .trailing, allowsFullSwipe: false){
                    Button(role: .destructive) {
                        proveedorEliminar = proveedor
                    } label: {
                        Label("Eliminar", systemImage: "trash")
                    }
                    Button{
                        Task {
                            await viewModel.enableProveedores(id: proveedor.id)
                            proveedorEliminar = nil
                        }
                    } label: {
                        Label("Habilitar", systemImage: "check")
                    }
                    .tint(.green)
                    Button {
                        proveedorEditar = proveedor
                    } label: {
                        Label("Editar", systemImage: "pencil")
                    }
                    .tint(.blue)
                }
        }
    }
}

