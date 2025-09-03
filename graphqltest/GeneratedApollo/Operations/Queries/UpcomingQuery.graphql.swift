// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

extension GeneratedApollo {
  class UpcomingQuery: GraphQLQuery {
    static let operationName: String = "UpcomingQuery"
    static let operationDocument: ApolloAPI.OperationDocument = .init(
      definition: .init(
        #"query UpcomingQuery($limit: Int) { launchesUpcoming(limit: $limit) { __typename launch_date_utc launch_site { __typename site_name } rocket { __typename rocket_type rocket_name } } }"#
      ))

    public var limit: GraphQLNullable<Int>

    public init(limit: GraphQLNullable<Int>) {
      self.limit = limit
    }

    public var __variables: Variables? { ["limit": limit] }

    struct Data: GeneratedApollo.SelectionSet {
      let __data: DataDict
      init(_dataDict: DataDict) { __data = _dataDict }

      static var __parentType: any ApolloAPI.ParentType { GeneratedApollo.Objects.Query }
      static var __selections: [ApolloAPI.Selection] { [
        .field("launchesUpcoming", [LaunchesUpcoming?]?.self, arguments: ["limit": .variable("limit")]),
      ] }

      var launchesUpcoming: [LaunchesUpcoming?]? { __data["launchesUpcoming"] }

      /// LaunchesUpcoming
      ///
      /// Parent Type: `Launch`
      struct LaunchesUpcoming: GeneratedApollo.SelectionSet {
        let __data: DataDict
        init(_dataDict: DataDict) { __data = _dataDict }

        static var __parentType: any ApolloAPI.ParentType { GeneratedApollo.Objects.Launch }
        static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("launch_date_utc", GeneratedApollo.Date?.self),
          .field("launch_site", Launch_site?.self),
          .field("rocket", Rocket?.self),
        ] }

        var launch_date_utc: GeneratedApollo.Date? { __data["launch_date_utc"] }
        var launch_site: Launch_site? { __data["launch_site"] }
        var rocket: Rocket? { __data["rocket"] }

        /// LaunchesUpcoming.Launch_site
        ///
        /// Parent Type: `LaunchSite`
        struct Launch_site: GeneratedApollo.SelectionSet {
          let __data: DataDict
          init(_dataDict: DataDict) { __data = _dataDict }

          static var __parentType: any ApolloAPI.ParentType { GeneratedApollo.Objects.LaunchSite }
          static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("site_name", String?.self),
          ] }

          var site_name: String? { __data["site_name"] }
        }

        /// LaunchesUpcoming.Rocket
        ///
        /// Parent Type: `LaunchRocket`
        struct Rocket: GeneratedApollo.SelectionSet {
          let __data: DataDict
          init(_dataDict: DataDict) { __data = _dataDict }

          static var __parentType: any ApolloAPI.ParentType { GeneratedApollo.Objects.LaunchRocket }
          static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("rocket_type", String?.self),
            .field("rocket_name", String?.self),
          ] }

          var rocket_type: String? { __data["rocket_type"] }
          var rocket_name: String? { __data["rocket_name"] }
        }
      }
    }
  }

}