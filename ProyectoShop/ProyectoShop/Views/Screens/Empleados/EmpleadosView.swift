//
//  EmpleadosView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//

import SwiftUI

struct EmpleadosView: View {
    @State private var viewModel = EmpleadosViewModel()
    
    var body: some View {
        Group {
            switch viewModel.estado {
                case .loading:
                    ProgressView("Cargando empleados...").scaleEffect(1.5)
                case .failed(let mensaje):
                    ContentUnavailableView("Error", systemImage: "exclamationmark.triangle",
                                           description: Text(mensaje))
                case .loaded(let empleados):
                    ScrollView(.horizontal, showsIndicators: false) {
                        // 1. Cambiamos el spacing a 0 para que no haya espacios en blanco entre pantallas
                        LazyHStack(spacing: 0) {
                            ForEach(empleados) { empleado in
                                EmpleadoPageView(empleado: empleado)
                                    // 2. Obliga a cada vista a tomar exactamente el ancho del ScrollView
                                    .containerRelativeFrame(.horizontal)
                            }
                        }
                        // 3. Define que los elementos del LazyHStack son los puntos de anclaje
                        .scrollTargetLayout()
                    }
                    // 4. Activa el comportamiento de paginación (snap)
                    .scrollTargetBehavior(.paging)
                    .ignoresSafeArea(edges: .bottom) // Evita espacios blancos abajo si EmpleadoPageView tiene fondo completo
            }
        }
        .navigationTitle("Empleados")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbarBackground(.hidden, for: .navigationBar) // Evita que la barra tape la imagen
                    .statusBarHidden(true)
                    .ignoresSafeArea()
        .task {
            await viewModel.getEmpleados()
        }
    }
}

#Preview {
    EmpleadosView()
}
