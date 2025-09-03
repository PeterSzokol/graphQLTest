// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

protocol GeneratedApollo_SelectionSet: ApolloAPI.SelectionSet & ApolloAPI.RootSelectionSet
where Schema == GeneratedApollo.SchemaMetadata {}

protocol GeneratedApollo_InlineFragment: ApolloAPI.SelectionSet & ApolloAPI.InlineFragment
where Schema == GeneratedApollo.SchemaMetadata {}

protocol GeneratedApollo_MutableSelectionSet: ApolloAPI.MutableRootSelectionSet
where Schema == GeneratedApollo.SchemaMetadata {}

protocol GeneratedApollo_MutableInlineFragment: ApolloAPI.MutableSelectionSet & ApolloAPI.InlineFragment
where Schema == GeneratedApollo.SchemaMetadata {}

extension GeneratedApollo {
  typealias SelectionSet = GeneratedApollo_SelectionSet

  typealias InlineFragment = GeneratedApollo_InlineFragment

  typealias MutableSelectionSet = GeneratedApollo_MutableSelectionSet

  typealias MutableInlineFragment = GeneratedApollo_MutableInlineFragment

  enum SchemaMetadata: ApolloAPI.SchemaMetadata {
    static let configuration: any ApolloAPI.SchemaConfiguration.Type = SchemaConfiguration.self

    static func objectType(forTypename typename: String) -> ApolloAPI.Object? {
      switch typename {
      case "Info": return GeneratedApollo.Objects.Info
      case "Launch": return GeneratedApollo.Objects.Launch
      case "LaunchRocket": return GeneratedApollo.Objects.LaunchRocket
      case "LaunchSite": return GeneratedApollo.Objects.LaunchSite
      case "Query": return GeneratedApollo.Objects.Query
      case "Roadster": return GeneratedApollo.Objects.Roadster
      default: return nil
      }
    }
  }

  enum Objects {}
  enum Interfaces {}
  enum Unions {}

}