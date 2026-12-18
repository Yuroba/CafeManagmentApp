//
//  CategoriasView.swift
//  ProyectoShop
//
//  Created by user301697 on 9/27/26.
//

import SwiftUI

struct CategoriasView: View {
    @State private var viewModel = CategoriasViewModel()
    var body: some View {
        
        
        Group {
            switch viewModel.estado{
            case.loading:
                ProgressView("Cargando categorias...").scaleEffect(1.5)
            case .failed(let mensaje):
                ContentUnavailableView("Error", systemImage: "exclamationmark.triangle",
                description: Text(mensaje))
                
            case .loaded(let categorias):
                List(categorias) { categoria in
                    VStack(alignment: .leading){
                        Text(categoria.nombre).font(.headline)
                        Text(categoria.descripcion).font(.subheadline)
                        Text(String(categoria.total)).font(.headline)
                    }
                }
            }
        }.navigationTitle("Categorias")
            .navigationBarTitleDisplayMode(.inline)
            .task{
            await viewModel.getCategorias()
        }
    }
}

#Preview {
    CategoriasView()
}
