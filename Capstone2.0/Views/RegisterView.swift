//
//  RegisterView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct RegisterView: View {
    
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        VStack {
            Text("Register Screen")
            
            Button("Create Account") {
                isLoggedIn = true
            }
        }
        .navigationTitle("Register")
    }
}
