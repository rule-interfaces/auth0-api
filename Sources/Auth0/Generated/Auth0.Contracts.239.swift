import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path.UserAttributeProfiles {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.UserAttributeProfiles {
    public func callAsFunction(_ id: String) -> Auth0.Path.UserAttributeProfiles.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.UserAttributeProfiles.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetUserAttributeProfileResponseContent { try await self.contract.userAttributeProfiles.get(id: self.id) }

    public func update(
        name: String? = nil,
        userId: Auth0.UserAttributeProfileUserId? = nil,
        userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties]? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateUserAttributeProfileResponseContent {
        try await self.contract.userAttributeProfiles.update(id: self.id, Auth0Contracts4.UserAttributeProfiles.Request.Update(name: name, userId: userId, userAttributes: userAttributes))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.userAttributeProfiles.delete(id: self.id) }
}
