//
//  ExampleService.swift
//  graphqltest
//
//  Created by Peter Karoly Szokol on 2025. 08. 26..
//

import ApolloAPI
import Foundation

class ExampleService {
    static func fetchRoadster(completion: @escaping (Result<GeneratedApollo.RoadsterQuery.Data.Roadster, Error>) -> Void) {
        let query = GeneratedApollo.RoadsterQuery()
        Network.shared.client.fetch(query: query) { result in
            switch result {
            case .success(let graphQLResult):
                if let roadster = graphQLResult.data?.roadster {
                    completion(.success(roadster))
                } else if let errors = graphQLResult.errors {
                    completion(.failure(NSError(
                        domain: "",
                        code: -1,
                        userInfo: [NSLocalizedDescriptionKey: errors.map { $0.localizedDescription }.joined(separator: ", ")]
                    )))
                }
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    static func fetchUpcomingLaunches(limit: Int, completion: @escaping (Result<[GeneratedApollo.UpcomingQuery.Data.LaunchesUpcoming], Error>) -> Void) {
        let date = Date()
        let formatter = ISO8601DateFormatter()
        let dateString = formatter.string(from: date)
        let apolloDate = GeneratedApollo.Date(dateString)

        // Pass the `dateString` as `launchDateUtc` in `GraphQLNullable`
        //let launchFind = GeneratedApollo.LaunchFind(launchDateUtc: .some(apolloDate))
        let query = GeneratedApollo.UpcomingQuery(limit: GraphQLNullable(integerLiteral: limit))//, find: GraphQLNullable(launchFind))
        
        Network.shared.client.fetch(query: query) { result in
            switch result {
            case .success(let graphQLResult):
                if let launchesUpcoming = graphQLResult.data?.launchesUpcoming?.compactMap({$0}) {
                    completion(.success(launchesUpcoming))
                } else if let errors = graphQLResult.errors {
                    let errorMessage = errors.map { $0.localizedDescription }.joined(separator: ", ")
                    completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: errorMessage])))
                }
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
