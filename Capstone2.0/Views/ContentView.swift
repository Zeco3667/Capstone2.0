//
//  ContentView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var isLoggedIn = false
    
    var body: some View {
        if isLoggedIn {
            MainTabView(isLoggedIn: $isLoggedIn)
        } else {
            AuthView(isLoggedIn: $isLoggedIn)
        }
    }
}

#Preview {
    ContentView()
}
