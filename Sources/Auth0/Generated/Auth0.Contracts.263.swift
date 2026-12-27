import Auth0_Contracts_4
public import Auth0_Types

extension Auth0.Path.Users.Item.RiskAssessments {
    public struct Clear: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item.RiskAssessments {
    public var clear: Auth0.Path.Users.Item.RiskAssessments.Clear { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.RiskAssessments.Clear {
    public func callAsFunction(connection: String, assessors: [String]) async throws(Auth0.Failure) {
        try await self.contract.users.riskAssessments.clear(id: self.id, Auth0Contracts4.Users.RiskAssessments.Clear.RequestValues.CallAsFunction(connection: connection, assessors: assessors))
    }
}
