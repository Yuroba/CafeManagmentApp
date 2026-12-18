//
//  LocalesView.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//

import SwiftUI
import MapKit
import Kingfisher
struct LocalesView: View {
    @State private var viewModel = LocalesViewModel()

    private static let coordenadaInicial = CLLocationCoordinate2D(
        latitude:  -12.074603,
        longitude: -77.06418
    )

    @State private var cameraPosition: MapCameraPosition = .userLocation(fallback: .camera(
        MapCamera(centerCoordinate: LocalesView.coordenadaInicial, distance: 800)
    ))
    @State private var localSelected: Local?

    var body: some View {
        Group {
            switch viewModel.estado {
            case .loading:
                ProgressView("Cargando locales...")
                    .scaleEffect(1.5)

            case .failed(let mensaje):
                ContentUnavailableView(
                    "Error",
                    systemImage: "exclamationmark.triangle",
                    description: Text(mensaje)
                )

            case .loaded(let locales):
                ZStack(alignment: .topTrailing){
                    Map(position: $cameraPosition, selection: $localSelected) {
                        ForEach(locales) { local in
                            let coordenada = CLLocationCoordinate2D(
                                latitude: local.latitud,
                                longitude: local.longitud
                            )
                            Marker(local.nombre, coordinate: coordenada)
                                .tint(Color.appsemiblack)
                            .tag(local)
                            
                        }
                    }
                    .sheet(item: $localSelected){ local in
                        
                        VStack {
                            Spacer()
                            tarjetaLocal(local)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .presentationDetents([.fraction(0.3)])
                        .presentationDragIndicator(.visible)
                        
                    }
                    
                    
                    NavigationLink(value: AppRoute.chart(locales: locales)){
                        Label("Estadísticas", systemImage: "chart.bar")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(Color.appsemiblack)
                            .foregroundStyle(Color.applight)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(radius: 3)
                        
                    }
                    
                }
            }
        }
        .navigationTitle("Locales")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.getLocales()
        }
    }
    private func tarjetaLocal(_ local: Local) -> some View {
            VStack(alignment: .leading, spacing: 14) {

                HStack(alignment: .top, spacing: 14) {
                    let rutaImagen = AppConfig.API_URL + (local.foto ?? "imagenes/nofoto.jpg")

                    if let url = URL(string: rutaImagen) {
                        KFImage(url)
                            .placeholder {
                                Color.gray.opacity(0.3)
                                    .overlay {
                                        ProgressView()
                                    }
                            }
                            .frame(width: 110, height: 110)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    VStack(alignment: .leading, spacing: 8) {


                        Text(local.nombre)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundStyle(.primary)
                            .fixedSize(horizontal: false, vertical: true)

                        Label {
                            Text(local.direccion)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .lineLimit(3)
                        } icon: {
                            Image(systemName: "mappin")
                                .foregroundStyle(.secondary)
                        }
                        .labelStyle(.titleAndIcon)
                    }

                    Spacer(minLength: 0)
                }

                HStack(spacing: 10) {

                    Button {
                        cameraPosition = .camera(
                            MapCamera(
                                centerCoordinate: CLLocationCoordinate2D(
                                    latitude: local.latitud,
                                    longitude: local.longitud
                                ),
                                distance: 600
                            )
                        )
                    } label: {
                        Label("Centrar mapa", systemImage: "location")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .frame(maxWidth: .infinity)
                            .frame(height: 46)
                            .foregroundStyle(Color.applight)
                            .background(Color.appsemiblack)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    Button {
                        localSelected = nil
                    } label: {
                        Image(systemName: "xmark")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .frame(width: 46, height: 46)
                            .foregroundStyle(Color.applight)
                            .background(Color.appblack)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
            .padding(16)
            .background(Color.applight)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .shadow(color: .black.opacity(0.12), radius: 16, y: 5)
            .padding(.horizontal, 16)
        }
}

#Preview {
    LocalesView()
}

