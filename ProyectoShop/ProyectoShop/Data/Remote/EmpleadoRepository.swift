//
//  EmpleadoRepository.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//

struct EmpleadosRepository {
    func listEmpleados() async throws -> [Empleado] { try await ApiClient.get("empleados.php") }
}
