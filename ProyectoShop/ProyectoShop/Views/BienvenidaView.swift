//
//  BienvenidaView.swift
//  ProyectoShop
//
//  Created by user301697 on 12/14/26.
//

import SwiftUI

struct BienvenidaView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var startAnimation = false
    
    private enum LogoPhase: CaseIterable {
        case inicial, pulso, asentado
    }
    var body: some View {
        VStack {
            VStack{
                Text("Bienvenido a Cafetoloco")
                    .font(AppTypography.title2)
                    .fontWeight(.semibold)
                Text("Desayunos, postres y bebidas para tus mañanas.")
                    .foregroundStyle(.secondary)
            }
            .opacity(startAnimation ? 1 : 0)
            .offset(y: (startAnimation || reduceMotion) ? 50.0 : 0.88) // modificamos la ubicación
            .animation(
                reduceMotion ? .easeInOut( duration: 0.35) : .spring(duration: 3.85, bounce: 0.5), value: startAnimation
                
            )
            Spacer()
            //Image(systemName: "bolt.shield.fill")
            Image("logo_cafeteria")
                .resizable()
                .scaledToFit()
                .phaseAnimator(LogoPhase.allCases, trigger: startAnimation){content, phase in
                    content
                        .scaleEffect(scale(for: phase))
                        .opacity(startAnimation ? 1 : 0)
                } animation : { phase in
                    if reduceMotion {
                        return .easeInOut(duration: 0.3)
                    }
                    switch phase {
                        case .inicial:
                            return .spring(duration: 0.6, bounce: 0.25)
                        case .pulso:
                            return .spring(duration: 0.45, bounce: 0.35)
                        case .asentado:
                            return .smooth(duration: 0.35)
                    }
                }
            Text("Feliz Dia").font(AppTypography.largeDisplay).tracking(-3)
                .foregroundStyle(AppColors.AppAccent)
            NavigationLink(value: AppRoute.inicio) {
                Text("Empezar").frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .tint(AppColors.AppSecondary)
        }
        .padding()
        .task {
            guard !startAnimation else { return }
            startAnimation = true
        }
    }
    
    private func scale(for phase: LogoPhase) -> CGFloat {
        guard startAnimation else { return reduceMotion ? 1.0: 0.65 }
        guard reduceMotion else { return 1.0 }
        switch phase {
            case .inicial: return 0.1
            case .pulso: return 10.80
            case .asentado: return 1.0
        }
    }
}

#Preview {
    BienvenidaView()
}
