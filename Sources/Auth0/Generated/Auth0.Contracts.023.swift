public import Auth0_Types

extension Auth0.Path {
    public struct AttackProtection: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var attackProtection: Auth0.Path.AttackProtection { .init(contract: contract) }
}
