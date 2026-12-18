//
//  HomeView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//
import SwiftUI

struct HomeView: View {
    var body: some View {
        TabView {
            NavigationStack {
                InicioView()
            }
            .tabItem {
                Label("Inicio", systemImage: "house")
            }
            
            
            
            NavigationStack {
                ExplorarView()
            }
            .tabItem {
                Label("Buscar", systemImage: "magnifyingglass")
            }
                LocalesView()
            
            .tabItem {
                Label("Mapa", systemImage: "map")
            }
            NavigationStack {
                LoginView()
            }
            .tabItem {
                Label("Asistente", systemImage: "person.circle.fill")
            }
            NavigationStack {
                LoginView()
            }
            .tabItem {
                Label("Profile", systemImage: "person")
            }
        }
        .tint(AppColors.AppPrimary)
    }
}


#Preview {
    HomeView()
}
