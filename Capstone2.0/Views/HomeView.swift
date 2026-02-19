//
//  HomeView.swift
//  Capstone2.0
//
//  Created by Student on 2/12/26.
//

import SwiftUI

struct HomeView: View {
    
    let jobs = [
        Job(
            title: "Mow Lawn",
            description: "Need lawn mowed",
            price: 30,
            profileImageURL: URL(string: "https://images.pexels.com/photos/1516680/pexels-photo-1516680.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=750&w=1260")!
        ),
        Job(
            title: "Move Couch",
            description: "Help move my couch, second story",
            price: 75,
            profileImageURL: URL(string: "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=750&w=1260")!
        ),
        Job(
            title: "Wash Car",
            description: "Full ma car",
            price: 50,
            profileImageURL: URL(string: "https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=750&w=1260")!
        )
    ]
    
    var body: some View {
        List(jobs) { job in
            NavigationLink(destination: JobDetailView(job: job)) {
                HStack(spacing: 12) {
                    // Profile image from URL
                    AsyncImage(url: job.profileImageURL) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(width: 44, height: 44)
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 44, height: 44)
                                .clipShape(Circle())
                        case .failure:
                            // Fallback avatar
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 44, height: 44)
                                .foregroundStyle(.secondary)
                        @unknown default:
                            EmptyView()
                                .frame(width: 44, height: 44)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(job.title)
                            .font(.headline)
                        Text(job.description)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    // Price formatted as currency
                    Text(job.price, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .font(.headline)
                        .foregroundStyle(.primary)
                }
                .padding(.vertical, 6)
            }
        }
        .navigationTitle("Job Board")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    CreateJobView()
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
