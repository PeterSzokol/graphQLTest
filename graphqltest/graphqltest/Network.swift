//
//  Network.swift
//  graphqltest
//
//  Created by Peter Karoly Szokol on 2025. 08. 26..
//

import Apollo
import Foundation

class Network {
    static let shared = Network()
    private(set) var client: ApolloClient

    private init() {
        let url = URL(string: "https://spacex-production.up.railway.app/")!
        client = ApolloClient(url: url)
    }
}
