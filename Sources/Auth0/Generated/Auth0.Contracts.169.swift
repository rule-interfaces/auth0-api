public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path {
    public struct Organizations: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var organizations: Auth0.Path.Organizations { .init(contract: contract) }
}

extension Auth0.Path.Organizations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil,
        sort: String? = nil,
        includeClientAssociationFor: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListOrganizationsResponseContent {
        try await self.contract.organizations.list(
            Auth0Contracts3.Organizations.Request.ListQuery(
                page: page,
                perPage: perPage,
                includeTotals: includeTotals,
                from: from,
                take: take,
                sort: sort,
                includeClientAssociationFor: includeClientAssociationFor
            )
        )
    }

    public func create(
        name: String,
        displayName: String? = nil,
        branding: Auth0.OrganizationBranding? = nil,
        metadata: [String: String]? = nil,
        enabledConnections: [Auth0.ConnectionForOrganization]? = nil,
        tokenQuota: Auth0.CreateTokenQuota? = nil,
        thirdPartyClientAccess: Auth0Contracts3.Organizations.Request.Create.ThirdPartyClientAccess? = nil,
        isAppEntitlementActive: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateOrganizationResponseContent {
        try await self.contract.organizations.create(
            Auth0Contracts3.Organizations.Request.Create(
                name: name,
                displayName: displayName,
                branding: branding,
                metadata: metadata,
                enabledConnections: enabledConnections,
                tokenQuota: tokenQuota,
                thirdPartyClientAccess: thirdPartyClientAccess,
                isAppEntitlementActive: isAppEntitlementActive
            )
        )
    }
}
