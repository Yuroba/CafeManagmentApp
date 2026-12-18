//
//  ProductoDetalleItemView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/19/26.
//
import SwiftUI
import Kingfisher


struct ProductoDetalleItemView: View {
    let producto: Producto

    @State private var cantidad: Int = 1

    
    private var rutaImagen: String {
        AppConfig.API_URL + (producto.foto ?? "imagenes/nofoto.jpg")
    }

    var body: some View {
        ScrollView(){
            VStack(alignment: .leading, spacing: 22) {

                // MARK: - Imagen del producto

                KFImage(URL(string: rutaImagen))
                    .placeholder {
                        ZStack {
                            Color.gray.opacity(0.08)
                            Image(systemName: "photo")
                                .font(.system(size: 40))
                                .foregroundStyle(.gray.opacity(0.5))
                        }
                    }
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 24))

                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 6) {
                        var disponible = producto.estado == 1 && producto.stock > 0 ? true : false
                        Circle()
                            .fill(disponible ? Color.green : Color.red)
                            .frame(width: 8, height: 8)
                        Text(disponible ? "Disponible" : "No disponible")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Text(producto.nombre)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)

                    HStack(alignment: .firstTextBaseline, spacing: 4) {
                        Text("S/")
                            .font(.headline)
                        Text(producto.precio)
                            .font(.title3)
                    }
                    .foregroundStyle(Color.appblack)
                    
                    let estrellas = producto.promedio_estrellas ?? 0.0
                    StarRatingView(rating: estrellas, totalCalificaciones: producto.total_valoraciones ?? 0)
                    
                    Grid(alignment: .leading, horizontalSpacing: 6, verticalSpacing: 5){
                        filaDato(etiqueta:"Stock", valor: String(producto.stock))
                        filaDato(etiqueta:"Categoria", valor: producto.categoria)
                        filaDato(etiqueta:"Proveedor", valor: producto.proveedor)
                        filaDato(etiqueta:"RUC", valor: producto.ruc)
                        filaDato(etiqueta:"Atencion al cliente", valor: producto.telefono)
                        
                    }
                    Text("Descripción").font(.headline).bold()
                    Text(producto.descripcion?.htmlToAttributedString() ?? "")
                }


                VStack(alignment: .leading, spacing: 12) {
                    Text("Cantidad")
                        .font(.headline)

                    HStack(spacing: 0) {
                        Button {
                            if cantidad > 1 {
                                cantidad -= 1
                            }
                        } label: {
                            Image(systemName: "minus")
                                .font(.system(size: 14, weight: .semibold))
                                .frame(width: 44, height: 44)
                                .contentShape(Rectangle())
                        }
                        .disabled(cantidad <= 1)
                        .foregroundStyle(
                            cantidad <= 1 ? Color.gray.opacity(0.4) : Color.primary
                        )

                        Text("\(cantidad)")
                            .font(.headline)
                            .frame(width: 48)

                        Button {
                            cantidad += 1
                        } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 14, weight: .semibold))
                                .frame(width: 44, height: 44)
                                .contentShape(Rectangle())
                        }
                        .foregroundStyle(.primary)
                    }
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.15), lineWidth: 1)
                    }
                }


                Button {
                
                } label: {
                    HStack(spacing: 10) {
                        Image(systemName: "cart.badge.plus")

                        Text("Añadir al carrito")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .foregroundStyle(.white)
                    .background(Color.black)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .buttonStyle(.glass)

            }
            .padding(20)
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 26))
            .shadow(color: .black.opacity(0.05), radius: 15, x: 0, y: 5)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            
        }
    }
}

#Preview {
    // ProductoDetalleItemView()
}

struct filaDato: View {
    let etiqueta: String
    let valor: String?
    var body: some View{
        if let valor = valor, !valor.isEmpty {
            GridRow{
                Text(etiqueta)
                    .foregroundColor(.secondary)
                    .gridColumnAlignment(.leading)
                Text(valor)
                    .foregroundColor(.primary)
                    .fontWeight(.medium)
                
            }
            Divider().gridCellColumns(2)
        }
    }
}

struct StarRatingView: View {
    let rating: Float
    let maxStars: Int = 5
    let totalCalificaciones: Int
    var body: some View{
        let pintadas = max(0, min(rating, Float(maxStars)))
        return VStack{
            HStack(spacing: 2){
                ForEach(1...maxStars, id: \.self) { index in
                    Image(systemName: Float(index) <= pintadas ? "star.fill" : "star")
                        .foregroundColor(Float(index) <= pintadas ? .yellow : .gray)
                        .font(.caption)
                }
                Text(String(rating))
            }
            Text("Valoraciones: \(String(totalCalificaciones))")
        }
    }
}
