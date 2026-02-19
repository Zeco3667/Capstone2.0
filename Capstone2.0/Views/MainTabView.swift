//
//  MainTabView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct MainTabView: View {
    
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        TabView {
            
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }
            
            NavigationStack {
                BuisnessView()
            }
            .tabItem {
                Label("Buisness", systemImage: "briefcase")
            }
            
            NavigationStack {
                MessagesView()
            }
            .tabItem {
                Label("Messages", systemImage: "bubble.left.and.bubble.right")
            }
            
            NavigationStack {
                ProfileView(isLoggedIn: $isLoggedIn)
            }
            .tabItem {
                Label("Profile", systemImage: "person")
            }
        }
    }
}

#Preview {
    NavigationView {
        MainTabView(isLoggedIn: .init(get: { true }, set: { _ in }))
    }
}

