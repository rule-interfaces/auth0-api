public import Auth0_Types

extension Auth0.Path {
    public struct RiskAssessments: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var riskAssessments: Auth0.Path.RiskAssessments { .init(contract: contract) }
}
