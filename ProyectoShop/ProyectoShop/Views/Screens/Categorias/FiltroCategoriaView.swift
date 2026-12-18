//
//  FiltroCategoriaView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/19/26.
//

import SwiftUI

struct FiltroCategoriaView: View {
    let cat: Categoria
    @Binding var idcategoria: Int
    var body: some View {
        
        HStack(spacing: 6) {
            Button{
                idcategoria = cat.id
            } label: {
                HStack(){
                    Image(systemName: "gearshape")
                        .imageScale(.small)
                    
                    Text(cat.nombre)
                        .font(.subheadline)
                    
                }
                .foregroundColor(
                    idcategoria == cat.id ? .white
                    : .black
                )
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(
            idcategoria == cat.id ? AppColors.AppPrimary
            : AppColors.AppBackground
        )
        .clipShape(Capsule())
    }
}

struct FiltroBadge: View {
    let nombre: String
    let icon: String
    let isSelected: Bool
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .imageScale(.small)
            Text(nombre)
            
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(isSelected ? AppColors.AppPrimary : AppColors.AppBackground)
        .foregroundStyle(isSelected ? .white : .black)
        .clipShape(Capsule())
    }
}
#Preview {
    //FiltroCategoriaView()
}
