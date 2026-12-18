//
//  MenuItems.swift
//  ProyectoShop
//
//  Created by user301697 on 12/14/26.
//


struct MenuItem: Identifiable, Hashable {
    let id:String
    let nombre:String
    let icono: String
    let ruta: AppRoute?
    public init(
        nombre:String,
        icono: String,
        ruta: AppRoute? = nil
    ){
        self.id = nombre
        self.nombre = nombre
        self.icono = icono
        self.ruta = ruta
    }
}

extension MenuItem {
    public static let dashboardItems: [MenuItem] = [
        MenuItem(nombre: "Empleados", icono:"person.3",
                 ruta: AppRoute.empleado),
        MenuItem(nombre: "Explorar", icono:"magnifyingglass",
                 ruta: AppRoute.explorar),
        MenuItem(nombre: "Mapa", icono: "map",
                 ruta: AppRoute.local),
        MenuItem(nombre: "Proveedores", icono: "square.grid.2x2",
                 ruta: AppRoute.proveedor),
        MenuItem(nombre: "Perfil", icono: "person",
                 ruta: AppRoute.login),
    ]
}
