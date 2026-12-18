//
//  ProductosView.swift
//  ProyectoShop
//
//  Created by user301697 on 9/27/26.
//
import SwiftUI

struct ProductosView: View {
    @State private var viewModel = ProductosViewModel()
    var body: some View {
        
        Group {
            switch viewModel.estado{
                case.loading:
                    ProgressView("Cargando productos...").scaleEffect(1.5)
                case .failed(let mensaje):
                    ContentUnavailableView("Error", systemImage: "exclamationmark.triangle",
                                           description: Text(mensaje))
                    
                case .loaded(let productos):
                    List(productos) { prod in
                        VStack(alignment: .leading){
                            Text(prod.nombre).font(.headline)
                            Text(prod.precio).font(.subheadline)
                        }
                    }
            }
        }.navigationTitle("Categorias")
            .navigationBarTitleDisplayMode(.inline)
            .task{
            await viewModel.getProductos()
        }
    }
}

#Preview {
    ProductosView()
}
