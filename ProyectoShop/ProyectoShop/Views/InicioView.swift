//
//  InicioView.swift
//  ProyectoShop
//
//  Created by user301697 on 9/20/26.
//

import SwiftUI

struct InicioView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var appeared = false
    @State private var seleccion = 0
    var body: some View {
                ZStack {
                    Color(AppColors.AppBackground)
                        .ignoresSafeArea()

                    Circle()
                        .fill(Color(red: 1.0, green: 0.85, blue: 0.95)) // Rosa suave
                        .frame(width: 400, height: 400)
                        .offset(x: -120, y: -400) // Posicionado en la esquina superior derecha
                        .blur(radius: 50) // Desenfoque fuerte para suavizar

                    
                    VStack(alignment: .leading, spacing:24) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Buenos dias")
                                    .font(AppTypography.body)
                                Text("Con hambre para esta noche?")
                                .font(AppTypography.body)
                            }
                            Spacer()
                            Image(systemName: "bolt.shield.fill")
                                .foregroundStyle(.tint)
                                .imageScale(.large)
                        }

                        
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

                        // Sec - Cafe exclusivo
                        ZStack{
                            GeometryReader{proxy in
                                Image("foto_establecimiento2")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: proxy.size.width)
                                //Color.black.opacity(0.4)
                                VStack(alignment: .leading){
                                    Text("Cafe exclusivos")
                                        .font(AppTypography.title2)
                                        .foregroundStyle(AppColors.AppBackground)
                                        .shadow(color: .black.opacity(0.5), radius: 4, x: 0, y: 2)
                                    
                                    Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit")
                                        .font(.system(size: 14, weight: .light))
                                        .foregroundStyle(.white)
                                        .shadow(color: .black.opacity(0.5), radius: 4, x: 0, y: 2)
                                    Spacer()
                                }
                                .frame(width:200)
                                .padding(.leading, 10)
                                .padding(.vertical, 30)
                                //.background(Color.Blue)
                                
                                
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 36))
                        }.frame(height: 200)

                        HStack{
                            VStack(alignment: .leading){
                                Text("Amigos")
                                .font(AppTypography.body)
                                Text("Jeremy Garcia")
                                .font(AppTypography.body)
                            }
                            Spacer()
                            Image(systemName: "bolt.shield.fill")
                                .foregroundStyle(.tint)
                                .imageScale(.large)
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.black)
                                .imageScale(.large)

                        }
                        // sec - prods

                        let columns = [
                            GridItem(.flexible(), spacing: 16),
                            GridItem(.flexible(), spacing: 16)
                        ]
                        HStack{
                            Text("Lo mas consumido")
                                .font(.title2)
                            Spacer()
                            Text("Ver m[as")
                                .foregroundStyle(Color.gray)
                        }
                        
                        LazyVGrid(columns: columns, spacing: 16) {
                            // Tarjeta 1
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Image("foto_cafe1")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 120)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))

                                VStack(alignment: .leading){
                                    Text("Café 1")
                                        .font(.headline)
                                    Text("Descripción blabla")
                                        .font(.caption)
                                        .foregroundStyle(.gray)
                                    Text("$4.50")
                                        .font(.subheadline)
                                        .bold()
                                    
                                }
                                .padding(.leading, 10)
                            }
                            .background(.white)

                            // Tarjeta 2
                            VStack(alignment: .leading, spacing: 8) {
                                Image("foto_cafe1")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 120)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))

                                VStack(alignment: .leading){
                                    Text("Café 2")
                                        .font(.headline)
                                    Text("Descripción blabla")
                                        .font(.caption)
                                        .foregroundStyle(.gray)
                                    Text("$4.50")
                                        .font(.subheadline)
                                        .bold()
                                    
                                }
                                .padding(.leading, 10)
                            }
                            .background(.white)
                        }
                        Spacer()
                    }
                    .padding(24)
                }
                
            
            .toolbar {
                ToolbarItemGroup(placement: .bottomBar) {
                    let menuItems = MenuItem.dashboardItems
                    
                    ForEach(Array(menuItems.enumerated()), id: \.element.id){index, item in
                        NavigationLink(value: item.ruta){
                            Label(item.nombre, systemImage: item.icono)
                        }.buttonStyle(TactilCardButtonStyle())
                            .opacity(appeared ? 1 : 0)
                            .offset(y: (appeared || reduceMotion ? 0 : 20))
                            .animation(
                                reduceMotion
                                ? .easeInOut(duration: 0.5)
                                : .spring(duration: 0.8, bounce:0.5).delay(Double(index) * 0.3), value: appeared
                            )
                        Spacer()
                        
                    }
                    
                }
            }
            .task {
                guard !appeared else { return }
                appeared = true
            }
        }
}

#Preview {
    InicioView()
}
