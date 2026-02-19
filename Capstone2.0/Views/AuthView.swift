//
//  AuthView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct AuthView: View {
    
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                Text("Job App")
                    .font(.largeTitle)
                
                NavigationLink("Login") {
                    LoginView(isLoggedIn: $isLoggedIn)
                }
                
                NavigationLink("Register") {
                    RegisterView(isLoggedIn: $isLoggedIn)
                }
            }
            .navigationTitle("Welcome")
        }
    }
}
