//
//  string_html.swift
//  ProyectoShop
//
//  Created by user301697 on 12/14/26.
//


import SwiftUI
import Foundation

extension String {
    func htmlToAttributedString() -> AttributedString {
        // 1. Ajuste de contenido HTML
        let adjustedHTML = self
            .replacingOccurrences(of: "</p>", with: "</p><br>")
            .replacingOccurrences(of: "<ul>", with: "<br><ul>")
        
        guard let data = adjustedHTML.data(using: .utf8) else {
            return AttributedString(self)
        }
        
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]
        
        do {
            let nsAttributedString = try NSAttributedString(data: data, options: options, documentAttributes: nil)

            var attributedString = try AttributedString(nsAttributedString, including: \.uiKit)

            attributedString.font = .body
            attributedString.foregroundColor = .primary
            
            return attributedString
        } catch {
            return AttributedString(self)
        }
    }
}
