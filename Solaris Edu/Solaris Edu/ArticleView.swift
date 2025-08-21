//
//  ArticleView.swift
//  Solaris Edu
//
//  Created by Edoardo on 11/08/25.
//

import SwiftUI

struct ArticleView: View {
    var planet: PlanetModel
    
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 15)
                .frame(width: 350, height: 100)
                .foregroundStyle(.yellow)
            
            ZStack{
                VStack{
                    RoundedRectangle(cornerRadius: 15)
                        .frame(width: 100, height: 90)
                    
                    ZStack{
                        VStack{
                            Image(planet.image)
                                .resizable()
                                .scaledToFit()
                                
                        }
                        .padding(.bottom, 50)
                    }
                    
                }
                .padding(.bottom, 1)
                .padding(.trailing, 240)
            }
            
        }
        
    }
}

#Preview {
    ArticleView(planet: PlanetModel(name: "Giove", image: "giove", colorCard: Color(red: 0.9529, green: 1.0, blue: 0.8863), colorButton: Color(red: 0.9529, green: 1.0, blue: 0.8863)))
}
