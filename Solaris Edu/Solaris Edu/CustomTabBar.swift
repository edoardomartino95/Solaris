//
//  CustomTabBar.swift
//  Solaris Edu
//
//  Created by Edoardo on 11/08/25.
//

import SwiftUI

struct CustomTabBar: View {
    @State private var selectedCategory: String = "house" // di default sarà la casetta la prima icona
    var body: some View {
        HStack(spacing: 70){
            ForEach(category, id: \.id) { img in
                //ciclo per tutto l'array per prelevare le immagini
                Button(action: {
                    selectedCategory = img.image
                }){
                    Image(systemName: img.image)
                        .foregroundStyle(selectedCategory == img.image ? .white : .gray)
                }
            }
        }
        .font(.title2)
        .frame(height: 80)
        .padding(.horizontal, 20)
        .background(.regularMaterial, in: .capsule)
    }
}
