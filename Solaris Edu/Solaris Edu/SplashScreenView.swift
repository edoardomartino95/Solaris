//
//  SplashScreenView.swift
//  Solaris Edu
//
//  Created by Edoardo Martino on 01/08/25.
//

import SwiftUI

struct SplashScreenView: View {
    
    @State private var isAnimating: Bool = false
    var body: some View {
        NavigationStack{
            ZStack{
                Color(Color(red: 0.1176, green: 0.1176, blue: 0.1176)) //1E1E1E
                    .ignoresSafeArea()
                
                VStack{
                    Text("Solaris Edu")
                        .foregroundStyle(.white)
                        .fontWeight(.bold)
                        .font(.system(size: 80))
                        .fontWidth(.condensed)
                        
                }
                .opacity(isAnimating ? 1 : 0)
                .offset(y: isAnimating ? 0 : -40)
                .animation(.easeOut(duration: 1), value: isAnimating)
                
                ZStack{
                    VStack{
                        Image("marte")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 250, height: 250)
                    }
                    .padding(.top, 400)
                    .padding(.trailing, 350)
                    
                    VStack{
                        Image("giove")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150, height: 150)
                    }
                    .padding(.bottom, 600)
                    .padding(.trailing, 300)
                    
                    VStack{
                        Image("saturno")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 300, height: 300)
                    }
                    .padding(.top, 550)
                    .padding(.leading, 300)
                    
                    VStack{
                        Image("terra")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 300, height: 300)
                    }
                    .padding(.bottom, 400)
                    .padding(.leading, 350)
                    
                    VStack{
                        Image("mercurio")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                    }
                    .padding(.bottom, 250)
                    .padding(.trailing, 150)
                    
                    VStack{
                        Image("urano")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150, height: 150)
                    }
                    .padding(.top, 230)
                    .padding(.leading, 200)
                    
                }
                
            }
        }
        .onAppear(perform: {
            isAnimating = true
        })
    }
}

#Preview {
    SplashScreenView()
}
