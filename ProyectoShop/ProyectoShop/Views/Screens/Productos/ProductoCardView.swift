//
//  ProductoCardView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/18/26.
//


import SwiftUI
import Kingfisher
struct ProductoCardView: View {
    let producto: Producto
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            let rutaImagen = AppConfig.API_URL + (producto.foto ?? "imagenes/nofoto.jpg")
            if let url = URL(string: rutaImagen){
                KFImage(url)
                    .placeholder {
                        Color.gray.opacity(0.3)
                            .overlay {
                                ProgressView()
                            }
                    }
                    .resizable()
                    .scaledToFill()
                    .frame(height: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                VStack(alignment: .leading){
                    Text(producto.nombre)
                        .font(.headline)
                        .foregroundStyle(Color.appblack)
                    Text(producto.precio)
                        .font(.subheadline)
                        .bold()
                        .foregroundStyle(Color.appsemiblack)
                }
                .padding(.horizontal, 9)
                .padding(.bottom, 4)
                
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(AppColors.AppBackground)
        
    }
}



