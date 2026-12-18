//
//  LocalRepository.swift
//  ProyectoShop
//
//  Created by user301697 on 11/20/26.
//


struct LocalRepository {
    func listLocales() async throws -> [Local] {
        try await ApiClient.get("locales.php")
    }
}
