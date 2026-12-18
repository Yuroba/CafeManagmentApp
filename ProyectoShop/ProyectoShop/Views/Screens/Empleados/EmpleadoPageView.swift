//
//  EmpleadoPageView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//

import SwiftUI
import Kingfisher

struct EmpleadoPageView: View {
    let empleado: Empleado

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .bottomLeading) {
                // Imagen de fondo con Kingfisher segura
                if let url = URL(string: AppConfig.API_URL + empleado.foto) {
                    KFImage(url)
                        .placeholder {
                            Color.gray.opacity(0.3)
                                .overlay {
                                    ProgressView()
                                }
                        }
                        .fade(duration: 0.25)
                        .resizable()
                        .scaledToFill()
                        .frame(width: proxy.size.width, height: proxy.size.height)
                        .clipped() // Evita desbordamiento fuera de la pantalla
                }

                // Gradiente vertical para mejorar contraste del texto
                LinearGradient(
                    colors: [
                        .clear,
                        .black.opacity(0.3),
                        .black.opacity(0.85)
                    ],
                    startPoint: .center,
                    endPoint: .bottom
                )

                // Datos del empleado alineados en la parte inferior
                VStack(alignment: .leading, spacing: 6) {
                    Text("\(empleado.nombres)")
                        .font(AppTypography.title2)
                        .bold()
                        .foregroundColor(.white)
                    
                    Text(empleado.cargo)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.85))
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 60) // Margen inferior para que no quede pegado al borde del dispositivo
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .ignoresSafeArea()
    }
}
