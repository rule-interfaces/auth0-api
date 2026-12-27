import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4

extension Auth0.Path {
    public struct TokenExchangeProfiles: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var tokenExchangeProfiles: Auth0.Path.TokenExchangeProfiles { .init(contract: contract) }
}

extension Auth0.Path.TokenExchangeProfiles {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListTokenExchangeProfileResponseContent {
        try await self.contract.tokenExchangeProfiles.list(Auth0Contracts4.TokenExchangeProfiles.Request.ListQuery(from: from, take: take))
    }

    public func create(name: String, subjectTokenType: String, actionId: String) async throws(Auth0.Failure) -> Auth0.CreateTokenExchangeProfileResponseContent {
        try await self.contract.tokenExchangeProfiles.create(Auth0Contracts4.TokenExchangeProfiles.Request.Create(name: name, subjectTokenType: subjectTokenType, actionId: actionId))
    }
}
