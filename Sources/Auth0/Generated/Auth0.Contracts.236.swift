import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path {
    public struct UserAttributeProfiles: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var userAttributeProfiles: Auth0.Path.UserAttributeProfiles { .init(contract: contract) }
}

extension Auth0.Path.UserAttributeProfiles {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListUserAttributeProfilesPaginatedResponseContent {
        try await self.contract.userAttributeProfiles.list(Auth0Contracts4.UserAttributeProfiles.Request.ListQuery(from: from, take: take))
    }

    public func create(
        name: String,
        userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties],
        userId: Auth0.UserAttributeProfileUserId? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateUserAttributeProfileResponseContent {
        try await self.contract.userAttributeProfiles.create(Auth0Contracts4.UserAttributeProfiles.Request.Create(name: name, userAttributes: userAttributes, userId: userId))
    }
}
