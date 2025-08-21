//
//  PlanetCardView.swift
//  Solaris Edu
//
//  Created by Edoardo Martino on 06/08/25.
//

import SwiftUI

struct PlanetCardView: View {
    let planet: PlanetModel
    @State private var isRotating = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(planet.colorCard)
                .frame(width: 250, height: 320)
                .shadow(radius: 8)
            
            VStack(spacing: 10) {
                Image(planet.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .shadow(radius: 5)
                    .rotationEffect(.degrees(isRotating ? -360 : 0))
                    .animation(
                        .linear(duration: 18).repeatForever(autoreverses: false),
                        value: isRotating
                    )
                    .onAppear {
                        isRotating = true
                    }
                
                Text(planet.name)
                    .font(.system(size: 25, weight: .bold))
                    .foregroundStyle(.black)
                    .fontWidth(.condensed)
                
                Image(systemName: "arrow.right")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                    .padding()
                    .background(Color(planet.colorButton))
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(Color.white, lineWidth: 2)
                    )
                
            }
        }
    }
}

#Preview {
    PlanetCardView(planet: PlanetModel(
        id: UUID(),
        name: "Saturno",
        image: "saturno",
        colorCard: Color(red: 0.9529, green: 1.0, blue: 0.8863),
        colorButton: Color(red: 0.3843, green: 0.5098, blue: 0.2275)
    ))
}


