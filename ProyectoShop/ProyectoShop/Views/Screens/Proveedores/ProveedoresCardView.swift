//
//  ProveedoresCardView.swift
//  ProyectoShop
//
//  Created by user301697 on 12/11/26.
//

import SwiftUI

struct ProveedoresCardView: View {
    let proveedor: Proveedor
    @State private var viewModel = ProveedoresViewModel()
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack{
                RoundedRectangle(cornerRadius: 5)
                    .fill(proveedor.estado == 1 ? Color.green:Color.red)
                    .frame(width: 21)
                
                Spacer()
                Text("#\(proveedor.id)").font(.title)
                    .foregroundStyle(.primary)
            }
            Text(proveedor.ruc).font(.headline)
                .foregroundStyle(.primary)
            
            Text(proveedor.empresa).font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
            Text(proveedor.contacto).font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
            Text(proveedor.telefono).font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }//VStack
        .padding(16)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.1), radius: 4, x:0, y: 3)
    }
}
