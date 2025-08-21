//
//  PlanetModel.swift
//  Solaris Edu
//
//  Created by Edoardo Martino on 05/08/25.
//

import SwiftUI

struct PlanetModel: Identifiable, Hashable {
    var id: UUID = .init()
    var name: String
    var image: String
    var colorCard: Color
    var colorButton: Color
}

var planetModel: [PlanetModel] = [
    PlanetModel(name: "Giove", image: "giove", colorCard: Color(red: 1.0, green: 0.9176, blue: 0.6980), colorButton: Color(red: 0.8078, green: 0.4549, blue: 0.1333)),
    PlanetModel(name: "Marte", image: "marte", colorCard: Color(red: 1.0, green: 0.4118, blue: 0.5529), colorButton: Color(red: 0.7294, green: 0.1216, blue: 0.2667)),
    PlanetModel(name: "Mercurio", image: "mercurio", colorCard: Color(red: 0.7686, green: 0.7176, blue: 0.9176), colorButton: Color(red: 0.4392, green: 0.3686, blue: 0.6627)),
    PlanetModel(name: "Nettuno", image: "nettuno", colorCard: Color(red: 0.8588, green: 0.9490, blue: 1.0), colorButton: Color(red: 0.7020, green: 0.9412, blue: 0.9804)),
    PlanetModel(name: "Saturno", image: "saturno", colorCard: Color(red: 0.9529, green: 1.0, blue: 0.8863), colorButton: Color(red: 0.3843, green: 0.5098, blue: 0.2275)),
    PlanetModel(name: "Terra", image: "terra", colorCard: Color(red: 0.7020, green: 0.9412, blue: 0.9804), colorButton: Color(red: 0.0, green: 0.8353, blue: 0.9608)),
    PlanetModel(name: "Urano", image: "urano", colorCard: Color(red: 0.8667, green: 0.8039, blue: 1.0), colorButton: Color(red: 0.4235, green: 0.2667, blue: 0.8667)),
    PlanetModel(name: "Venere", image: "venere", colorCard: Color(red: 1.0, green: 0.9176, blue: 0.6980), colorButton: Color(red: 1.0, green: 0.6039, blue: 0.0235)),
]
