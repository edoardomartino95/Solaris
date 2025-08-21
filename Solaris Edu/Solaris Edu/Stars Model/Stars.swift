//
//  Stars.swift
//  Solaris Edu
//
//  Created by Edoardo Martino on 04/08/25.
//

import SwiftUI

struct Stars: View {
    var body: some View {
        VStack{
            StarModel()
        }
        .padding(.bottom, 30)
        .padding(.trailing, 100)
        
        VStack{
            StarModel()
                .font(.system(size: 10))
        }
        .padding(.bottom, 140)
        .padding(.leading, 100)
        
        VStack{
            StarModel()
                .font(.system(size: 10))
        }
        .padding(.top, 30)
        .padding(.leading, 340)
        
        VStack{
            StarModel()
                .font(.system(size: 10))
        }
        .padding(.bottom, 100)
        .padding(.trailing, 300)
        
        VStack{
            StarModel()
        }
        .padding(.top, 180)
        .padding(.leading, 300)
        
        VStack{
            StarModel()
                .font(.system(size: 10))
        }
        .padding(.top, 430)
        .padding(.leading, 335)
        
        VStack{
            StarModel()
                .font(.system(size: 10))
        }
        .padding(.top, 360)
        .padding(.trailing, 350)
        
        VStack{
            StarModel()
        }
        .padding(.top, 530)
        .padding(.trailing, 250)
        
        VStack{
            StarModel()
                .font(.system(size: 10))
        }
        .padding(.top, 690)
        .padding(.leading, 30)
        
        VStack{
            StarModel()
                .font(.system(size: 10))
        }
        .padding(.top, 780)
        .padding(.trailing, 130)
    }
}
