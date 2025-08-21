//
//  TabBarModel.swift
//  Solaris Edu
//
//  Created by Edoardo on 11/08/25.
//

import SwiftUI

struct TabBarModel: Identifiable, Hashable {
    var id: UUID = .init()
    var image: String
}

//array di tipo TabBarModel

var category: [TabBarModel] = [
    TabBarModel(image: "house"),
    TabBarModel(image: "magnifyingglass")
]

