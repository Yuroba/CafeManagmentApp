//
//  ProveedorFormView.swift
//  ProyectoShop
//
//  Created by user301697 on 12/11/26.
//
import SwiftUI

struct ProveedorFormView: View {
    @Environment(\.dismiss) private var dismiss
    
    let proveedor: Proveedor?
    let onSave: (String, String, String, String) async -> Bool
    
    @State private var ruc: String
    @State private var empresa: String
    @State private var contacto: String
    @State private var telefono: String
    @State private var isSubmitting = false
    
    init(proveedor: Proveedor? = nil, onSave: @escaping (String, String, String, String) async -> Bool){
        self.proveedor = proveedor
        self.onSave = onSave
        _ruc = State(initialValue: proveedor?.ruc ?? "")
        _empresa = State(initialValue: proveedor?.empresa ?? "")
        _contacto = State(initialValue: proveedor?.contacto ?? "")
        _telefono = State(initialValue: proveedor?.telefono ?? "")
    }
    
    private var isValid: Bool {
        !ruc.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !empresa.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !contacto.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !telefono.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        NavigationStack{
            Form {
                Section("Datos del Proveedor"){
                    TextField("RUC", text: $ruc)
                    TextField("Nombre de la empresa", text: $empresa)
                    TextField("contacto de la empresa", text: $contacto)
                    TextField("telefono de la empresa", text: $telefono)
                }
            }
            .navigationTitle(proveedor == nil ? "Nuevo Proveedor" : "Editar Proveedor")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancelar"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction){
                    Button(isSubmitting ? "Guardando" : "Guardar"){
                        Task{
                            isSubmitting = true
                            let success = await onSave(
                                ruc.trimmingCharacters(in: .whitespacesAndNewlines),
                                empresa.trimmingCharacters(in: .whitespacesAndNewlines),
                                contacto.trimmingCharacters(in: .whitespacesAndNewlines),
                                telefono.trimmingCharacters(in: .whitespacesAndNewlines)
                            )
                            isSubmitting = false
                            if success {
                                dismiss()
                            }
                        }
                    }
                    .disabled(!isValid || isSubmitting)
                }
            }
        
        }
    }
}

