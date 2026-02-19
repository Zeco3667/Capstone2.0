//
//  LoginView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct LoginView: View {
    
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        VStack {
            Text("Login Screen")
            
            Button("Login") {
                isLoggedIn = true
            }
        }
        .navigationTitle("Login")
    }
}
