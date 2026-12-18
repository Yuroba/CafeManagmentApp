//
//  ExplorarView.swift
//  ProyectoShop
//
//  Created by user301697 on 9/22/26.
//

import SwiftUI
import Kingfisher

struct ExplorarView: View {
    @State private var viewModel = ProductosViewModel()
    @State private var viewModelCat = CategoriasViewModel()
    @State private var idcategoria: Int = 0
    var body: some View {
            ZStack {
                Color(AppColors.AppBackground)
                    .ignoresSafeArea()
                Circle()
                    .fill(Color(red: 1.0, green: 0.85, blue: 0.95)) // Rosa suave
                    .frame(width: 400, height: 400)
                    .offset(x: -120, y: -400)
                    .blur(radius: 50)

                VStack(alignment: .leading, spacing:24) {
                    

                    HStack(spacing:12){
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.gray)
                            .imageScale(.large)
                        Text("Buscar productos...")
                        .foregroundStyle(.gray)
                        Spacer()
                        Image(systemName: "gearshape")
                            .foregroundStyle(.black)
                            .imageScale(.large)
                    }
                    .padding(16)
                    .background(Color(.white))
                    .clipShape(RoundedRectangle(cornerRadius: 36))
                    .padding(.horizontal, 14)
                    
                    // Categorias
                    ScrollView(.horizontal, showsIndicators: false) {
                        Group {
                            switch viewModelCat.estado{
                                case .loading:
                                    ProgressView("Cargando categorias...").scaleEffect(1.5)
                                case .failed(let mensaje):
                                    ContentUnavailableView("Error", systemImage: "exclamationmark.triangle",
                                    description: Text(mensaje))
                                    
                                case .loaded(let categorias):
                                    
                                    HStack(spacing: 12) {
                                        Button {
                                            idcategoria = 0
                                        } label: {
                                            Text("All")
                                                .foregroundColor(idcategoria == 0 ? .white : .black)
                                                .padding(.horizontal, 16)
                                                .padding(.vertical, 10)
                                                .background(
                                                    idcategoria == 0
                                                    ? AppColors.AppPrimary
                                                    : AppColors.AppBackground
                                                )
                                                .clipShape(Capsule())
                                        }
                                        ForEach(categorias) { cat in
                                            FiltroCategoriaView(cat: cat, idcategoria: $idcategoria)
                                        }
                                    }
                                    .padding(.vertical, 4)
                            }
                        }
                        .task{
                            await viewModelCat.getCategorias()
                        }
                    }
                    .padding(.horizontal, 14)
                    
                    
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(spacing: 16){
                            
                            ScrollView(.horizontal, showsIndicators: false){
                                VStack(alignment: .leading){
                                    HStack(spacing: 10) {
                                        FiltroBadge(nombre: "Favoritos", icon: "gearshape", isSelected: false)
                                        FiltroBadge(nombre: "Top", icon: "gearshape", isSelected: true)
                                        FiltroBadge(nombre: "Revs", icon: "gearshape", isSelected: false)
                                    }
                                    
                                }
                            }
                            
                            Group {
                                switch viewModel.estado{
                                    case.loading:
                                        ProgressView("Cargando Productos...").scaleEffect(1.5)
                                    case .failed(let mensaje):
                                        ContentUnavailableView("Error", systemImage: "exclamationmark.triangle",
                                                               description: Text(mensaje))
                                        
                                    case .loaded(let productos):
                                        let columns = [
                                            GridItem(.flexible()),
                                            GridItem(.flexible())
                                        ]
                                        LazyVGrid(columns: columns, alignment: .center) {
                                            // Tarjeta
                                            
                                            ForEach(productos, id: \.id){ prod in
                                                NavigationLink(destination: ProductoDetalleView(producto: prod)){
                                                    ProductoCardView(producto: prod)
                                                }
                                                
                                                
                                                
                                            }
                                        }
                                    }
                            }
                            .task(id: idcategoria){
                                await viewModel.getProductosByCategoria(idCategoria: idcategoria)
                            }
                        }
                        .padding(14)
                    }
                    .background(Color(.white))
                }
            }
            .navigationTitle("Explorar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(){
                    NavigationLink(value: AppRoute.local){
                        Label(
                            "Mapa",
                            systemImage: "map.fill"
                        )
                    }
                }
            }
        }
    
    
}


    
#Preview {
    ExplorarView()
}
