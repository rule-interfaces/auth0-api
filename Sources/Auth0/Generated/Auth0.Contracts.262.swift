public import Auth0_Types

extension Auth0.Path.Users.Item {
    public struct RiskAssessments: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var riskAssessments: Auth0.Path.Users.Item.RiskAssessments { .init(contract: contract, id: id) }
}
