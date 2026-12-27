public import Auth0_Types

extension Auth0 {
    public struct Path: Sendable {
        package let contract: Auth0Contracts.API

        public init(_ api: Auth0Contracts.API) { contract = api }
    }
}

extension Auth0.Path {
    public struct Actions: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var actions: Auth0.Path.Actions { .init(contract: contract) }
}
