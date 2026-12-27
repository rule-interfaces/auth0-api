public import Auth0_Types

extension Auth0.Path.Organizations {
    public struct Name: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Organizations {
    public var name: Auth0.Path.Organizations.Name { .init(contract: contract) }
}
