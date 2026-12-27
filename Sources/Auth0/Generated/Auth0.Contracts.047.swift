public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0.Path {
    public struct Clients: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var clients: Auth0.Path.Clients { .init(contract: contract) }
}

extension Auth0.Path.Clients {
    public func list(
        fields: String? = nil,
        includeFields: Bool? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil,
        isGlobal: Bool? = nil,
        isFirstParty: Bool? = nil,
        appType: String? = nil,
        externalClientId: String? = nil,
        q: String? = nil
    ) async throws(Auth0.Failure) -> Auth0Contracts1.Clients.Reply.List {
        try await self.contract.clients.list(
            Auth0Contracts1.Clients.Request.ListQuery(
                fields: fields,
                includeFields: includeFields,
                page: page,
                perPage: perPage,
                includeTotals: includeTotals,
                from: from,
                take: take,
                isGlobal: isGlobal,
                isFirstParty: isFirstParty,
                appType: appType,
                externalClientId: externalClientId,
                q: q
            )
        )
    }

    public func create(
        name: String,
        description: String? = nil,
        logoUri: String? = nil,
        callbacks: [String]? = nil,
        oidcLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
        oidcBackchannelLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
        sessionTransfer: Auth0.ClientSessionTransferConfiguration? = nil,
        allowedOrigins: [String]? = nil,
        webOrigins: [String]? = nil,
        clientAliases: [String]? = nil,
        allowedClients: [String]? = nil,
        allowedLogoutUrls: [String]? = nil,
        grantTypes: [String]? = nil,
        tokenEndpointAuthMethod: Auth0Contracts1.Clients.Request.Create.TokenEndpointAuthMethod? = nil,
        isTokenEndpointIpHeaderTrusted: Bool? = nil,
        appType: Auth0Contracts1.Clients.Request.Create.AppType? = nil,
        isFirstParty: Bool? = nil,
        oidcConformant: Bool? = nil,
        jwtConfiguration: Auth0.ClientJwtConfiguration? = nil,
        encryptionKey: Auth0.ClientEncryptionKey? = nil,
        sso: Bool? = nil,
        crossOriginAuthentication: Bool? = nil,
        crossOriginLoc: String? = nil,
        ssoDisabled: Bool? = nil,
        customLoginPageOn: Bool? = nil,
        customLoginPage: String? = nil,
        customLoginPagePreview: String? = nil,
        formTemplate: String? = nil,
        addons: Auth0.ClientAddons? = nil,
        clientMetadata: JSON? = nil,
        mobile: Auth0.ClientMobile? = nil,
        initiateLoginUri: String? = nil,
        nativeSocialLogin: Auth0.NativeSocialLogin? = nil,
        fedcmLogin: Auth0.FedCMLogin? = nil,
        refreshToken: Auth0.ClientRefreshTokenConfiguration? = nil,
        defaultOrganization: Auth0.ClientDefaultOrganization? = nil,
        organizationUsage: Auth0Contracts1.Clients.Request.Create.OrganizationUsage? = nil,
        organizationRequireBehavior: Auth0Contracts1.Clients.Request.Create.OrganizationRequireBehavior? = nil,
        organizationDiscoveryMethods: [Auth0Contracts1.Clients.Request.Create.OrganizationDiscoveryMethods]? = nil,
        clientAuthenticationMethods: Auth0.ClientCreateAuthenticationMethod? = nil,
        requirePushedAuthorizationRequests: Bool? = nil,
        requireProofOfPossession: Bool? = nil,
        signedRequestObject: Auth0.ClientSignedRequestObjectWithPublicKey? = nil,
        tokenVaultPrivilegedAccess: Auth0.ClientTokenVaultPrivilegedAccessWithPublicKey? = nil,
        complianceLevel: Auth0Contracts1.Clients.Request.Create.ComplianceLevel? = nil,
        skipNonVerifiableCallbackUriConfirmationPrompt: Bool? = nil,
        tokenExchange: Auth0.ClientTokenExchangeConfiguration? = nil,
        parRequestExpiry: Int64? = nil,
        tokenQuota: Auth0.CreateTokenQuota? = nil,
        resourceServerIdentifier: String? = nil,
        identityAssertionAuthorizationGrant: Auth0.CreateIdentityAssertionAuthorizationGrant? = nil,
        anonymousSessions: Auth0.CreateAnonymousSessions? = nil,
        enforceAnonSessionTransferNetworkBinding: Auth0Contracts1.Clients.Request.Create.EnforceAnonSessionTransferNetworkBinding? = nil,
        thirdPartySecurityMode: Auth0Contracts1.Clients.Request.Create.ThirdPartySecurityMode? = nil,
        redirectionPolicy: Auth0Contracts1.Clients.Request.Create.RedirectionPolicy? = nil,
        expressConfiguration: Auth0.ExpressConfiguration? = nil,
        b2bIntegrationConfiguration: Auth0.B2bIntegrationConfiguration? = nil,
        myOrganizationConfiguration: Auth0.ClientMyOrganizationPostConfiguration? = nil,
        asyncApprovalNotificationChannels: [Auth0Contracts1.Clients.Request.Create.AsyncApprovalNotificationChannels]? = nil,
        oidcSupport: Auth0.ClientOidcSupportPost? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateClientResponseContent {
        try await self.contract.clients.create(
            Auth0Contracts1.Clients.Request.Create(
                name: name,
                description: description,
                logoUri: logoUri,
                callbacks: callbacks,
                oidcLogout: oidcLogout,
                oidcBackchannelLogout: oidcBackchannelLogout,
                sessionTransfer: sessionTransfer,
                allowedOrigins: allowedOrigins,
                webOrigins: webOrigins,
                clientAliases: clientAliases,
                allowedClients: allowedClients,
                allowedLogoutUrls: allowedLogoutUrls,
                grantTypes: grantTypes,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                isTokenEndpointIpHeaderTrusted: isTokenEndpointIpHeaderTrusted,
                appType: appType,
                isFirstParty: isFirstParty,
                oidcConformant: oidcConformant,
                jwtConfiguration: jwtConfiguration,
                encryptionKey: encryptionKey,
                sso: sso,
                crossOriginAuthentication: crossOriginAuthentication,
                crossOriginLoc: crossOriginLoc,
                ssoDisabled: ssoDisabled,
                customLoginPageOn: customLoginPageOn,
                customLoginPage: customLoginPage,
                customLoginPagePreview: customLoginPagePreview,
                formTemplate: formTemplate,
                addons: addons,
                clientMetadata: clientMetadata,
                mobile: mobile,
                initiateLoginUri: initiateLoginUri,
                nativeSocialLogin: nativeSocialLogin,
                fedcmLogin: fedcmLogin,
                refreshToken: refreshToken,
                defaultOrganization: defaultOrganization,
                organizationUsage: organizationUsage,
                organizationRequireBehavior: organizationRequireBehavior,
                organizationDiscoveryMethods: organizationDiscoveryMethods,
                clientAuthenticationMethods: clientAuthenticationMethods,
                requirePushedAuthorizationRequests: requirePushedAuthorizationRequests,
                requireProofOfPossession: requireProofOfPossession,
                signedRequestObject: signedRequestObject,
                tokenVaultPrivilegedAccess: tokenVaultPrivilegedAccess,
                complianceLevel: complianceLevel,
                skipNonVerifiableCallbackUriConfirmationPrompt: skipNonVerifiableCallbackUriConfirmationPrompt,
                tokenExchange: tokenExchange,
                parRequestExpiry: parRequestExpiry,
                tokenQuota: tokenQuota,
                resourceServerIdentifier: resourceServerIdentifier,
                identityAssertionAuthorizationGrant: identityAssertionAuthorizationGrant,
                anonymousSessions: anonymousSessions,
                enforceAnonSessionTransferNetworkBinding: enforceAnonSessionTransferNetworkBinding,
                thirdPartySecurityMode: thirdPartySecurityMode,
                redirectionPolicy: redirectionPolicy,
                expressConfiguration: expressConfiguration,
                b2bIntegrationConfiguration: b2bIntegrationConfiguration,
                myOrganizationConfiguration: myOrganizationConfiguration,
                asyncApprovalNotificationChannels: asyncApprovalNotificationChannels,
                oidcSupport: oidcSupport
            )
        )
    }
}
