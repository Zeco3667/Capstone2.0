//
//  JobDetailView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct JobDetailView: View {
    
    let job: Job
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text(job.title)
                .font(.largeTitle)
            
            Text(job.description)
            
            NavigationLink("Message Poster") {
                ChatView()
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Job Detail")
    }
}
