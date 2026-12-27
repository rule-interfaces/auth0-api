public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_4
public import Auth0_Types_5

extension Auth0.Path.Organizations {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Organizations {
    public func callAsFunction(_ id: String) -> Auth0.Path.Organizations.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Organizations.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetOrganizationResponseContent { try await self.contract.organizations.get(id: self.id) }

    public func update(
        displayName: String? = nil,
        name: String? = nil,
        branding: Auth0.OrganizationBranding? = nil,
        metadata: [String: String]? = nil,
        tokenQuota: Auth0.UpdateTokenQuota? = nil,
        thirdPartyClientAccess: Auth0Contracts3.Organizations.Request.Update.ThirdPartyClientAccess? = nil,
        isAppEntitlementActive: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateOrganizationResponseContent {
        try await self.contract.organizations.update(
            id: self.id,
            Auth0Contracts3.Organizations.Request.Update(
                displayName: displayName,
                name: name,
                branding: branding,
                metadata: metadata,
                tokenQuota: tokenQuota,
                thirdPartyClientAccess: thirdPartyClientAccess,
                isAppEntitlementActive: isAppEntitlementActive
            )
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.organizations.delete(id: self.id) }
}
