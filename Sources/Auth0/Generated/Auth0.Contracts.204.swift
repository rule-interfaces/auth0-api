public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
public import JSON

extension Auth0.Path {
    public struct ResourceServers: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var resourceServers: Auth0.Path.ResourceServers { .init(contract: contract) }
}

extension Auth0.Path.ResourceServers {
    public func list(
        identifiers: [String]? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        includeFields: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListResourceServerResponseContent {
        try await self.contract.resourceServers.list(
            Auth0Contracts3.ResourceServers.Request.ListQuery(identifiers: identifiers, page: page, perPage: perPage, includeTotals: includeTotals, includeFields: includeFields)
        )
    }

    public func create(
        identifier: String,
        name: String? = nil,
        scopes: [Auth0.ResourceServerScope]? = nil,
        signingAlg: Auth0Contracts3.ResourceServers.Request.Create.SigningAlg? = nil,
        signingSecret: String? = nil,
        allowOfflineAccess: Bool? = nil,
        allowOnlineAccess: Bool? = nil,
        allowOnlineAccessWithEphemeralSessions: Bool? = nil,
        tokenLifetime: Int64? = nil,
        tokenLifetimeForAnonymousAccessTokens: Int64? = nil,
        tokenDialect: Auth0Contracts3.ResourceServers.Request.Create.TokenDialect? = nil,
        skipConsentForVerifiableFirstPartyClients: Bool? = nil,
        enforcePolicies: Bool? = nil,
        accessToken: Auth0.ResourceServerAccessToken? = nil,
        tokenEncryption: Auth0.ResourceServerTokenEncryption? = nil,
        consentPolicy: String? = nil,
        requireConsentNonRepudiation: Bool? = nil,
        authorizationDetails: [JSON]? = nil,
        proofOfPossession: Auth0.ResourceServerProofOfPossession? = nil,
        subjectTypeAuthorization: Auth0.ResourceServerSubjectTypeAuthorization? = nil,
        authorizationPolicy: Auth0.ResourceServerAuthorizationPolicy? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateResourceServerResponseContent {
        try await self.contract.resourceServers.create(
            Auth0Contracts3.ResourceServers.Request.Create(
                identifier: identifier,
                name: name,
                scopes: scopes,
                signingAlg: signingAlg,
                signingSecret: signingSecret,
                allowOfflineAccess: allowOfflineAccess,
                allowOnlineAccess: allowOnlineAccess,
                allowOnlineAccessWithEphemeralSessions: allowOnlineAccessWithEphemeralSessions,
                tokenLifetime: tokenLifetime,
                tokenLifetimeForAnonymousAccessTokens: tokenLifetimeForAnonymousAccessTokens,
                tokenDialect: tokenDialect,
                skipConsentForVerifiableFirstPartyClients: skipConsentForVerifiableFirstPartyClients,
                enforcePolicies: enforcePolicies,
                accessToken: accessToken,
                tokenEncryption: tokenEncryption,
                consentPolicy: consentPolicy,
                requireConsentNonRepudiation: requireConsentNonRepudiation,
                authorizationDetails: authorizationDetails,
                proofOfPossession: proofOfPossession,
                subjectTypeAuthorization: subjectTypeAuthorization,
                authorizationPolicy: authorizationPolicy
            )
        )
    }
}
