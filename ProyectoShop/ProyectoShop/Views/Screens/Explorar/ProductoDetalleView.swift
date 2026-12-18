//
//  ProductoDetalleView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/19/26.
//

import SwiftUI

struct ProductoDetalleView: View {
    let producto: Producto
    
    @State private var viewModel = ProductoDetalleViewModel()
    var body: some View {
        Group {
            switch viewModel.estado {
                case .loading:
                    ProgressView("Cargando detalle de producto...").scaleEffect(1.5)
                case .failed(let mensaje):
                    ContentUnavailableView("Error", systemImage: "exclamationmark.triangle",
                                           description: Text(mensaje))
                case .loaded(let productos):
                if let productoDetalle = productos.first {
                    ProductoDetalleItemView(producto: productoDetalle)
                    
                }
            }
        }.navigationTitle(producto.nombre)
            .navigationBarTitleDisplayMode(.inline)
        .task{
            await viewModel.getProductoDetalle(idProducto: producto.id)
        }
    }
}

#Preview {
    //ProductoDetalleView()
}
