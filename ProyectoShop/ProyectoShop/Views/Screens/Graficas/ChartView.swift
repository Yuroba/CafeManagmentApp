//
//  ChartView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//

import SwiftUI
import Charts

struct ChartView: View {
    
    let locales: [Local]
    
    var body: some View {
        Chart(locales) { dato in
            BarMark(
                // y, x = horizontal | x, y = vertical
                x: .value("Valor", dato.cantidad_usuarios),
                y: .value("Local", dato.nombre),
            )
            .cornerRadius(8)
            .foregroundStyle(by: .value("Local", dato.nombre))
            .opacity(0.7)
            .annotation(position: .overlay, alignment: .leading){
                Text(dato.nombre)
                    .font(.system(size:16, weight: .bold))
                    .foregroundColor(.black)
                    .padding(.leading, 8)
            }
        }
        .chartLegend(.hidden)
        .chartYAxis(.hidden)
        .frame(height:400)
        .padding()
    }
}
#Preview {
    //ChartView()
}
