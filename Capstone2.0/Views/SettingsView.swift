//
//  SettingsView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct SettingsView: View {
    
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        List {
            NavigationLink("Account Settings") {
                AccountSettingsView()
            }
            
            NavigationLink("Privacy Settings") {
                PrivacySettingsView()
            }
            
            NavigationLink("Notifications") {
                NotificationsSettingsView()
            }
            
            NavigationLink("About") {
                AboutView()
            }
            
            Button("Logout") {
                isLoggedIn = false
            }
        }
        .navigationTitle("Settings")
    }
}
