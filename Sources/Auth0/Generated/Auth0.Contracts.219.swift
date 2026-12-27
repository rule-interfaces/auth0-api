public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path {
    public struct SelfServiceProfiles: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var selfServiceProfiles: Auth0.Path.SelfServiceProfiles { .init(contract: contract) }
}

extension Auth0.Path.SelfServiceProfiles {
    public func list(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListSelfServiceProfilesResponseContent {
        try await self.contract.selfServiceProfiles.list(Auth0Contracts4.SelfServiceProfiles.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals))
    }

    public func create(
        name: String,
        description: String? = nil,
        branding: Auth0.SelfServiceProfileBrandingProperties? = nil,
        allowedStrategies: [Auth0Contracts4.SelfServiceProfiles.Request.Create.AllowedStrategies]? = nil,
        userAttributes: [Auth0.SelfServiceProfileUserAttribute]? = nil,
        userAttributeProfileId: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateSelfServiceProfileResponseContent {
        try await self.contract.selfServiceProfiles.create(
            Auth0Contracts4.SelfServiceProfiles.Request.Create(
                name: name,
                description: description,
                branding: branding,
                allowedStrategies: allowedStrategies,
                userAttributes: userAttributes,
                userAttributeProfileId: userAttributeProfileId
            )
        )
    }
}
