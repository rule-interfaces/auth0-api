public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5

extension Auth0.Path {
    public struct ClientGrants: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var clientGrants: Auth0.Path.ClientGrants { .init(contract: contract) }
}

extension Auth0.Path.ClientGrants {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil,
        audience: String? = nil,
        clientId: String? = nil,
        allowAnyOrganization: Bool? = nil,
        subjectType: Auth0Contracts1.ClientGrants.Request.ListQuery.SubjectType? = nil,
        defaultFor: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListClientGrantResponseContent {
        try await self.contract.clientGrants.list(
            Auth0Contracts1.ClientGrants.Request.ListQuery(
                perPage: perPage,
                page: page,
                includeTotals: includeTotals,
                from: from,
                take: take,
                audience: audience,
                clientId: clientId,
                allowAnyOrganization: allowAnyOrganization,
                subjectType: subjectType,
                defaultFor: defaultFor
            )
        )
    }

    public func create(
        audience: String,
        clientId: String? = nil,
        defaultFor: String? = nil,
        organizationUsage: Auth0Contracts1.ClientGrants.Request.Create.OrganizationUsage? = nil,
        allowAnyOrganization: Bool? = nil,
        scope: [String]? = nil,
        subjectType: Auth0Contracts1.ClientGrants.Request.Create.SubjectType? = nil,
        authorizationDetailsTypes: [String]? = nil,
        allowAllScopes: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateClientGrantResponseContent {
        try await self.contract.clientGrants.create(
            Auth0Contracts1.ClientGrants.Request.Create(
                audience: audience,
                clientId: clientId,
                defaultFor: defaultFor,
                organizationUsage: organizationUsage,
                allowAnyOrganization: allowAnyOrganization,
                scope: scope,
                subjectType: subjectType,
                authorizationDetailsTypes: authorizationDetailsTypes,
                allowAllScopes: allowAllScopes
            )
        )
    }
}
