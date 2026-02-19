//
//  BuisnessView.swift
//  Capstone2.0
//
//  Created by Student on 2/13/26.
//

import SwiftUI

struct BuisnessView: View {
    
    let buisnesses = [
        Buisness(title: "Plumbing", description: "Need lawn mowed.", priceRange: "50-150 an hour", profileImageURL: URL(string:"https://images.pexels.com/photos/13312223/pexels-photo-13312223.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=750&w=1260")),
        Buisness(title: "Electrician", description: "Help moving couch.", priceRange: "50-150 an hour", profileImageURL: URL(string:"https://images.pexels.com/photos/9679179/pexels-photo-9679179.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=750&w=1260")),
        Buisness(title: "Catering", description: "Full detail wash.", priceRange: "50-150 an hour", profileImageURL: URL(string:"https://images.pexels.com/photos/7140426/pexels-photo-7140426.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=750&w=1260"))
    ]
    
    var body: some View {
        List(buisnesses) { buisness in
            NavigationLink(destination: BuisnessDetailView(buisness: buisness)) {
                HStack(spacing: 16) {
                    
                    // Business Image
                    AsyncImage(url: buisness.profileImageURL) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 60, height: 60)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                    // Title + Price
                    VStack(alignment: .leading, spacing: 4) {
                        Text(buisness.title)
                            .font(.headline)
                        
                        Text(buisness.priceRange)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 6)
            }
        }
        .navigationTitle("Business Board")
        
    }
}

#Preview {
    BuisnessView()
}
