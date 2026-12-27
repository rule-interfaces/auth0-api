public import Auth0_Types

extension Auth0.Path.Guardian {
    public struct Enrollments: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian {
    public var enrollments: Auth0.Path.Guardian.Enrollments { .init(contract: contract) }
}
