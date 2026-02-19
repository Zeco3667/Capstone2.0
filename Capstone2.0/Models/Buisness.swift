//
//  Buisness.swift
//  Capstone2.0
//
//  Created by Student on 2/13/26.
//

import Foundation

struct Buisness: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let priceRange : String
    let profileImageURL: URL?
}
