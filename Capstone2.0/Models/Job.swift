//
//  Job.swift
//  CapStone
//
//  Created by Student on 2/12/26.
//

import Foundation

struct Job: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let price: Double
    let profileImageURL: URL?
}
