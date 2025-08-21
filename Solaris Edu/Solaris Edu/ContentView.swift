//
//  ContentView.swift
//  Solaris Edu
//
//  Created by Edoardo Martino on 31/07/25.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("isOnboardingViewActive") var isOnboardingViewActive: Bool = true
    @State private var isShowingSplashScreen: Bool = true
    
    var body: some View {
        if isShowingSplashScreen{
            SplashScreenView()
                .onAppear{
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3){
                        withAnimation {
                            isShowingSplashScreen = false
                        }
                    }
                }
        } else {
            if isOnboardingViewActive{
                OnboardingView()
            } else {
                HomeView()
            }
        }
    }
}

#Preview {
    ContentView()
}
