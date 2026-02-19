//
//  MessagesView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct MessagesView: View {
    var body: some View {
        List {
            NavigationLink("Conversation 1") {
                ChatView()
            }
            
            NavigationLink("Conversation 2") {
                ChatView()
            }
        }
        .navigationTitle("Messages")
    }
}
