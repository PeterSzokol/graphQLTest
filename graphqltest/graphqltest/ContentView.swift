//
//  ContentView.swift
//  graphqltest
//
//  Created by Peter Karoly Szokol on 2025. 08. 25..
//

import SwiftUI

class ContentViewModel: ObservableObject {
    @Published var roadster: GeneratedApollo.RoadsterQuery.Data.Roadster?
    @Published var launchesUpcoming: [GeneratedApollo.UpcomingQuery.Data.LaunchesUpcoming]?
    @Published var errorMessage: String?

    func fetchRoadster() {
        ExampleService.fetchRoadster { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let roadster):
                    self.roadster = roadster
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    func fetchUpcomingLaunches(limit: Int) {
        ExampleService.fetchUpcomingLaunches(limit: limit) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let launchesUpcoming):
                    self.launchesUpcoming = launchesUpcoming
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
}

struct ContentView: View {
    @StateObject private var viewModel = ContentViewModel()
    
    var body: some View {
        VStack {
            if let launchesUpcoming = viewModel.launchesUpcoming, !launchesUpcoming.isEmpty {
                List(launchesUpcoming, id: \.launch_date_utc) { launch in
                    VStack(alignment: .leading) {
                        Text("Rocket Name: \(launch.rocket?.rocket_name ?? "Unknown")")
                        Text("Rocket Type: \(launch.rocket?.rocket_type ?? "Unknown")")
                        Text("Launch Site: \(launch.launch_site?.site_name ?? "Unknown")")
                        Text("Launch Date: \(launch.launch_date_utc ?? "Unknown Date")")
                    }
                }
            } else if let errorMessage = viewModel.errorMessage {
                Text("Error: \(errorMessage)")
                    .foregroundColor(.red)
            }
            if let roadster = viewModel.roadster {
                VStack {
                    Image(systemName: "star.fill")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Text("\(roadster.apoapsis_au ?? 0)")
                }
                .padding()
            } else if let errorMessage = viewModel.errorMessage {
                Text("Error: \(errorMessage)")
                    .foregroundColor(.red)
            } else {
                ProgressView("Fetching Data...")
            }
        }
        .onAppear {
            viewModel.fetchRoadster()
            viewModel.fetchUpcomingLaunches(limit: 100)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
