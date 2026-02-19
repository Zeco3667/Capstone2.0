//
//  BuisnessDetailView.swift
//  Capstone2.0
//
//  Created by Student on 2/13/26.
//

import SwiftUI

struct BuisnessDetailView: View {
    
    let buisness: Buisness
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text(buisness.title)
                .font(.largeTitle)
            
            Text(buisness.description)
            
            NavigationLink("Message Poster") {
                ChatView()
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Buisness Detail")
    }
}
