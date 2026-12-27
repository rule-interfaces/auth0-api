public import Auth0_Contracts_2
public import Auth0_Types

extension Auth0.Path.Guardian {
    public struct Policies: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian {
    public var policies: Auth0.Path.Guardian.Policies { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Policies {
    public func list() async throws(Auth0.Failure) -> [Auth0Contracts2.Guardian.Policies.Reply.List] { try await self.contract.guardian.policies.list() }

    public func replace(_ request: [Auth0Contracts2.Guardian.Policies.Request.ReplaceBody]) async throws(Auth0.Failure) -> [Auth0Contracts2.Guardian.Policies.Reply.Replace] {
        try await self.contract.guardian.policies.replace(request)
    }
}
