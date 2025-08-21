//
//  OnboardingView.swift
//  Solaris Edu
//
//  Created by Edoardo Martino on 01/08/25.
//

import SwiftUI

struct OnboardingView: View {
    @AppStorage("isOnboardingViewActive") var isOnboardingViewActive: Bool = true
    @State private var isRotating: Bool = false
    @State private var isAnimating: Bool = false
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color(Color(red: 0.1176, green: 0.1176, blue: 0.1176)) //oppure 1E1E1E
                    .ignoresSafeArea()
                
                VStack{
                    Text("Esplora \nl'Universo")
                        .foregroundStyle(.white)
                        .fontWeight(.bold)
                        .font(.system(size: 63))
                        .fontWidth(.condensed)
                }
                .padding(.trailing, 115)
                .padding(.bottom, 560)
                
                VStack{
                    Text("Viaggia attraverso il cosmo \ncon la mia app")
                        .foregroundStyle(.white)
                        
                }
                .padding(.trailing, 140)
                .padding(.bottom, 360)
                
                ZStack{
                    VStack{
                        Button(action: {
                            isOnboardingViewActive.toggle()
                        }){
                            RoundedRectangle(cornerRadius: 15)
                                .frame(width: 170, height: 50)
                                .foregroundStyle(.white)
                        }
                        
                    }
                    VStack{
                        Text("Iniziamo")
                            .fontWeight(.bold)
                            .foregroundStyle(.black)
                            .fontWidth(.condensed)
                    }
                }
                .padding(.trailing, 190)
                .padding(.bottom, 200)
                
                ZStack{
                    
                    VStack{
                        Image("giove")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 160, height: 160)
                            .rotationEffect(.degrees(isRotating ? 360 : 0))
                            .animation(
                                Animation.linear(duration: 10).repeatForever(autoreverses: false),
                                value: isRotating
                            )
                            .onAppear{
                                isRotating = true
                            }
                    }
                    .padding(.bottom, 120)
                    .padding(.leading, 250)
                    
                    VStack{
                        Image("mercurio")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 160, height: 160)
                            .rotationEffect(.degrees(isRotating ? -360 : 0))
                            .animation(
                                Animation.linear(duration: 2).repeatForever(autoreverses: false),
                                value: isRotating
                            )
                            .onAppear{
                                isRotating = true
                            }
                    }
                    .padding(.top, 100)
                    .padding(.trailing, 350)
                    
                    VStack{
                        Image("urano")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 180, height: 180)
                            .rotationEffect(.degrees(isRotating ? 360 : 0))
                            .animation(
                                Animation.linear(duration: 6).repeatForever(autoreverses: false),
                                value: isRotating
                            )
                            .onAppear{
                                isRotating = true
                            }
                    }
                    .padding(.top, 700)
                    .padding(.trailing, 300)
                    
                    VStack{
                        Image("marte")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 350, height: 350)
                            .rotationEffect(.degrees(isRotating ? -360 : 0))
                            .animation(
                                Animation.linear(duration: 18).repeatForever(autoreverses: false),
                                value: isRotating
                            )
                            .onAppear{
                                isRotating = true
                            }
                    }
                    .padding(.top, 700)
                    .padding(.leading, 300)
                    
                    VStack{
                        Image("terra")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 510, height: 510)
                            .rotationEffect(.degrees(isRotating ? 360 : 0))
                            .animation(
                                Animation.linear(duration: 20).repeatForever(autoreverses: false),
                                value: isRotating
                            )
                            .onAppear{
                                isRotating = true
                            }
                    }
                    .padding(.top, 290)
                    .padding(.horizontal, 300)
                    
                   Stars()
                }
                
            }
        }
        
        .preferredColorScheme(.dark)
        .onAppear(perform: {
            isAnimating = true
        })
    }
}





#Preview {
    OnboardingView()
}
