//
//  AppRoute.swift
//  ProyectoShop
//
//  Created by user301697 on 9/20/26.
//


import SwiftUI

enum AppRoute: Hashable {
    case login
    case inicio
    case explorar
    case empleado
    case productodetalle(producto: Producto)
    case local
    case proveedor
    case chart(locales: [Local])
}

@Observable
final class AppRouter {
    public var path: NavigationPath = NavigationPath()
    public init() {}
    public func navigate(to route: AppRoute) {
        path.append(route)
    }
    public func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    public func popToRoot() {
        path = NavigationPath()
    }
}
