// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI

extension GeneratedApollo {
  class RoadsterQuery: GraphQLQuery {
    static let operationName: String = "RoadsterQuery"
    static let operationDocument: ApolloAPI.OperationDocument = .init(
      definition: .init(
        #"query RoadsterQuery { company { __typename ceo } roadster { __typename apoapsis_au } }"#
      ))

    public init() {}

    struct Data: GeneratedApollo.SelectionSet {
      let __data: DataDict
      init(_dataDict: DataDict) { __data = _dataDict }

      static var __parentType: any ApolloAPI.ParentType { GeneratedApollo.Objects.Query }
      static var __selections: [ApolloAPI.Selection] { [
        .field("company", Company?.self),
        .field("roadster", Roadster?.self),
      ] }

      var company: Company? { __data["company"] }
      var roadster: Roadster? { __data["roadster"] }

      /// Company
      ///
      /// Parent Type: `Info`
      struct Company: GeneratedApollo.SelectionSet {
        let __data: DataDict
        init(_dataDict: DataDict) { __data = _dataDict }

        static var __parentType: any ApolloAPI.ParentType { GeneratedApollo.Objects.Info }
        static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("ceo", String?.self),
        ] }

        var ceo: String? { __data["ceo"] }
      }

      /// Roadster
      ///
      /// Parent Type: `Roadster`
      struct Roadster: GeneratedApollo.SelectionSet {
        let __data: DataDict
        init(_dataDict: DataDict) { __data = _dataDict }

        static var __parentType: any ApolloAPI.ParentType { GeneratedApollo.Objects.Roadster }
        static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("apoapsis_au", Double?.self),
        ] }

        var apoapsis_au: Double? { __data["apoapsis_au"] }
      }
    }
  }

}