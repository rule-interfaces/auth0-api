public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
public import JSON

extension Auth0.Path.ResourceServers {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.ResourceServers {
    public func callAsFunction(_ id: String) -> Auth0.Path.ResourceServers.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.ResourceServers.Item {
    public func get(includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.GetResourceServerResponseContent {
        try await self.contract.resourceServers.get(id: self.id, Auth0Contracts3.ResourceServers.Request.GetQuery(includeFields: includeFields))
    }

    public func update(
        name: String? = nil,
        scopes: [Auth0.ResourceServerScope]? = nil,
        signingAlg: Auth0Contracts3.ResourceServers.Request.Update.SigningAlg? = nil,
        signingSecret: String? = nil,
        skipConsentForVerifiableFirstPartyClients: Bool? = nil,
        allowOfflineAccess: Bool? = nil,
        allowOnlineAccess: Bool? = nil,
        allowOnlineAccessWithEphemeralSessions: Bool? = nil,
        tokenLifetime: Int64? = nil,
        tokenLifetimeForAnonymousAccessTokens: Int64? = nil,
        tokenDialect: Auth0Contracts3.ResourceServers.Request.Update.TokenDialect? = nil,
        enforcePolicies: Bool? = nil,
        accessToken: Auth0.ResourceServerAccessToken? = nil,
        tokenEncryption: Auth0.ResourceServerTokenEncryption? = nil,
        consentPolicy: String? = nil,
        requireConsentNonRepudiation: Bool? = nil,
        authorizationDetails: [JSON]? = nil,
        proofOfPossession: Auth0.ResourceServerProofOfPossession? = nil,
        subjectTypeAuthorization: Auth0.ResourceServerSubjectTypeAuthorization? = nil,
        authorizationPolicy: Auth0.ResourceServerAuthorizationPolicy? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateResourceServerResponseContent {
        try await self.contract.resourceServers.update(
            id: self.id,
            Auth0Contracts3.ResourceServers.Request.Update(
                name: name,
                scopes: scopes,
                signingAlg: signingAlg,
                signingSecret: signingSecret,
                skipConsentForVerifiableFirstPartyClients: skipConsentForVerifiableFirstPartyClients,
                allowOfflineAccess: allowOfflineAccess,
                allowOnlineAccess: allowOnlineAccess,
                allowOnlineAccessWithEphemeralSessions: allowOnlineAccessWithEphemeralSessions,
                tokenLifetime: tokenLifetime,
                tokenLifetimeForAnonymousAccessTokens: tokenLifetimeForAnonymousAccessTokens,
                tokenDialect: tokenDialect,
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

    public func delete() async throws(Auth0.Failure) { try await self.contract.resourceServers.delete(id: self.id) }
}
