//
//  search.swift
//  Solaris Edu
//
//  Created by Edoardo on 11/08/25.
//

import SwiftUI

struct search: View {
    @State private var isSearchable: String = ""
    @Environment(\.colorScheme) var colorscheme
    
    var body: some View {
        NavigationStack{
            
        }
        .searchable(text: $isSearchable, prompt: "Cerca pianeti")
    }
}

#Preview {
    search()
}
