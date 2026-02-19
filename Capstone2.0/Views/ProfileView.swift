//
//  ProfileView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct ProfileView: View {
    @Binding var isLoggedIn: Bool

    var body: some View {
        List {
            NavigationLink("Edit Profile") {
                EditProfileView()
            }
            
            NavigationLink("My Jobs") {
                MyJobsView()
            }
            NavigationLink("Setiings") {
                SettingsView(isLoggedIn: $isLoggedIn)
            }
        }
        .navigationTitle("Profile")
    }
}

