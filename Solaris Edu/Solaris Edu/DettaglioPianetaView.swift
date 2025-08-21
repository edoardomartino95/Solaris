//
//  DettaglioPianetaView.swift
//  Solaris Edu
//
//  Created by Edoardo Martino on 05/08/25.
//

import SwiftUI

struct DettaglioPianetaView: View {
    @Environment(\.dismiss) var dismiss
    let planet: PlanetModel
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.black.ignoresSafeArea()
                
                ScrollView{
                    
                }
            }
            .gesture(
                DragGesture()
                    .onEnded{ value in
                        if value.translation.width > 100{ //100 soglia di rilevazione
                            dismiss()
                        }
                    })
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Text(planet.name)
                        .font(.system(size: 40, weight: .bold))
                        .fontWidth(.condensed)
                        .foregroundStyle(.white)
                }
            }
            
        }
    }
}

let saturnoPreview = planetModel.first(where: { $0.name == "Saturno" })!

#Preview {
    DettaglioPianetaView(planet: saturnoPreview)
}

