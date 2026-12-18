//
//  ContentView.swift
//  ProyectoShop
//
//  Created by user301697 on 9/20/26.
//

import SwiftUI

struct ContentView: View {
    @State private var path = NavigationPath()
    var body: some View {
        NavigationStack(path: $path) {
            BienvenidaView().navigationDestination(for: AppRoute.self) { route in
            
                switch route {
                case .inicio:
                    InicioView()
                case .login:
                    LoginView()
                case .empleado:
                    EmpleadosView()
                case .explorar:
                    ExplorarView()
                case .productodetalle(let producto):
                    ProductoDetalleView(producto: producto)
                case .local:
                    LocalesView()
                case .proveedor:
                    ProveedoresView()
                case .chart(let locales):
                    ChartView(locales: locales)
                    
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
