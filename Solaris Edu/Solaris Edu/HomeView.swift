//
//  HomeView.swift
//  Solaris Edu
//
//  Created by Edoardo Martino on 31/07/25.
//

import SwiftUI

struct HomeView: View {
    
    @AppStorage("onboarding") var isOnboardingViewActive: Bool = false
    
    @State private var isSearchable: String = ""
    @State private var isRotating: Bool = false
    
    
    var filter: [PlanetModel] {
        if isSearchable.isEmpty {
            return planetModel
        } else {
            return planetModel.filter {
                $0.name.localizedCaseInsensitiveContains(isSearchable)
            }
        }
    }
    
    var body: some View {
        NavigationStack{
            ZStack {
                Color(red: 0.1176, green: 0.1176, blue: 0.1176) // Sfondo #1E1E1E
                    .ignoresSafeArea()
                
                ScrollView {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 30) {
                            ForEach(filter, id: \.id) { planet in
                                PlanetCardView(planet: planet)
                                
                            }
                        }
                        .padding(.horizontal, 30)
                        .padding(.top, 50)
                    }
                }
                
                VStack{
                    CustomTabBar()
                }
                .padding(.top, 600)
                
                VStack{
                    
                    ArticleView(planet: PlanetModel(name: "Giove", image: "giove", colorCard: Color(red: 0.9529, green: 1.0, blue: 0.8863), colorButton: Color(red: 0.9529, green: 1.0, blue: 0.8863)))
                }
                .padding(.top, 300)
            
            }
            
        }
        .searchable(text: $isSearchable, prompt: "Cerca Pianeti")
        .preferredColorScheme(.dark)
        
        
    }
}

#Preview {
    HomeView()
}
