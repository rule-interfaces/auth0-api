public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_6
public import JSON

extension Auth0.Path.Clients {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Clients {
    public func callAsFunction(_ id: String) -> Auth0.Path.Clients.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Clients.Item {
    public func get(fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.GetClientResponseContent {
        try await self.contract.clients.get(id: self.id, Auth0Contracts1.Clients.Request.GetQuery(fields: fields, includeFields: includeFields))
    }

    public func update(
        name: String? = nil,
        description: String? = nil,
        clientSecret: String? = nil,
        logoUri: String? = nil,
        callbacks: [String]? = nil,
        oidcLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
        oidcBackchannelLogout: Auth0.ClientOIDCBackchannelLogoutSettings? = nil,
        sessionTransfer: Auth0.ClientSessionTransferConfiguration? = nil,
        allowedOrigins: [String]? = nil,
        webOrigins: [String]? = nil,
        grantTypes: [String]? = nil,
        clientAliases: [String]? = nil,
        allowedClients: [String]? = nil,
        allowedLogoutUrls: [String]? = nil,
        jwtConfiguration: Auth0.ClientJwtConfiguration? = nil,
        encryptionKey: Auth0.ClientEncryptionKey? = nil,
        sso: Bool? = nil,
        crossOriginAuthentication: Bool? = nil,
        crossOriginLoc: String? = nil,
        ssoDisabled: Bool? = nil,
        customLoginPageOn: Bool? = nil,
        tokenEndpointAuthMethod: Auth0Contracts1.Clients.Request.Update.TokenEndpointAuthMethod? = nil,
        isTokenEndpointIpHeaderTrusted: Bool? = nil,
        appType: Auth0Contracts1.Clients.Request.Update.AppType? = nil,
        isFirstParty: Bool? = nil,
        oidcConformant: Bool? = nil,
        customLoginPage: String? = nil,
        customLoginPagePreview: String? = nil,
        tokenQuota: Auth0.UpdateTokenQuota? = nil,
        identityAssertionAuthorizationGrant: Auth0.UpdateIdentityAssertionAuthorizationGrant? = nil,
        anonymousSessions: Auth0.UpdateAnonymousSessions? = nil,
        enforceAnonSessionTransferNetworkBinding: Auth0Contracts1.Clients.Request.Update.EnforceAnonSessionTransferNetworkBinding? = nil,
        formTemplate: String? = nil,
        addons: Auth0.ClientAddons? = nil,
        clientMetadata: JSON? = nil,
        mobile: Auth0.ClientMobile? = nil,
        initiateLoginUri: String? = nil,
        nativeSocialLogin: Auth0.NativeSocialLoginPatch? = nil,
        fedcmLogin: Auth0.FedCMLoginPatch? = nil,
        refreshToken: Auth0.ClientRefreshTokenConfiguration? = nil,
        defaultOrganization: Auth0.ClientDefaultOrganization? = nil,
        organizationUsage: Auth0Contracts1.Clients.Request.Update.OrganizationUsage? = nil,
        organizationRequireBehavior: Auth0Contracts1.Clients.Request.Update.OrganizationRequireBehavior? = nil,
        organizationDiscoveryMethods: [Auth0Contracts1.Clients.Request.Update.OrganizationDiscoveryMethods]? = nil,
        clientAuthenticationMethods: Auth0.ClientAuthenticationMethod? = nil,
        requirePushedAuthorizationRequests: Bool? = nil,
        requireProofOfPossession: Bool? = nil,
        signedRequestObject: Auth0.ClientSignedRequestObjectWithCredentialId? = nil,
        tokenVaultPrivilegedAccess: Auth0.ClientTokenVaultPrivilegedAccessWithCredentialId? = nil,
        complianceLevel: Auth0Contracts1.Clients.Request.Update.ComplianceLevel? = nil,
        skipNonVerifiableCallbackUriConfirmationPrompt: Bool? = nil,
        tokenExchange: Auth0.ClientTokenExchangeConfigurationOrNull? = nil,
        parRequestExpiry: Int64? = nil,
        expressConfiguration: Auth0.ExpressConfigurationOrNull? = nil,
        b2bIntegrationConfiguration: Auth0.B2bIntegrationConfiguration? = nil,
        myOrganizationConfiguration: Auth0.ClientMyOrganizationPatchConfiguration? = nil,
        asyncApprovalNotificationChannels: [Auth0Contracts1.Clients.Request.Update.AsyncApprovalNotificationChannels]? = nil,
        thirdPartySecurityMode: Auth0Contracts1.Clients.Request.Update.ThirdPartySecurityMode? = nil,
        redirectionPolicy: Auth0Contracts1.Clients.Request.Update.RedirectionPolicy? = nil,
        oidcSupport: Auth0.ClientOidcSupportPatch? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateClientResponseContent {
        try await self.contract.clients.update(
            id: self.id,
            Auth0Contracts1.Clients.Request.Update(
                name: name,
                description: description,
                clientSecret: clientSecret,
                logoUri: logoUri,
                callbacks: callbacks,
                oidcLogout: oidcLogout,
                oidcBackchannelLogout: oidcBackchannelLogout,
                sessionTransfer: sessionTransfer,
                allowedOrigins: allowedOrigins,
                webOrigins: webOrigins,
                grantTypes: grantTypes,
                clientAliases: clientAliases,
                allowedClients: allowedClients,
                allowedLogoutUrls: allowedLogoutUrls,
                jwtConfiguration: jwtConfiguration,
                encryptionKey: encryptionKey,
                sso: sso,
                crossOriginAuthentication: crossOriginAuthentication,
                crossOriginLoc: crossOriginLoc,
                ssoDisabled: ssoDisabled,
                customLoginPageOn: customLoginPageOn,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                isTokenEndpointIpHeaderTrusted: isTokenEndpointIpHeaderTrusted,
                appType: appType,
                isFirstParty: isFirstParty,
                oidcConformant: oidcConformant,
                customLoginPage: customLoginPage,
                customLoginPagePreview: customLoginPagePreview,
                tokenQuota: tokenQuota,
                identityAssertionAuthorizationGrant: identityAssertionAuthorizationGrant,
                anonymousSessions: anonymousSessions,
                enforceAnonSessionTransferNetworkBinding: enforceAnonSessionTransferNetworkBinding,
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
                expressConfiguration: expressConfiguration,
                b2bIntegrationConfiguration: b2bIntegrationConfiguration,
                myOrganizationConfiguration: myOrganizationConfiguration,
                asyncApprovalNotificationChannels: asyncApprovalNotificationChannels,
                thirdPartySecurityMode: thirdPartySecurityMode,
                redirectionPolicy: redirectionPolicy,
                oidcSupport: oidcSupport
            )
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.clients.delete(id: self.id) }

    public func rotateSecret() async throws(Auth0.Failure) -> Auth0.RotateClientSecretResponseContent { try await self.contract.clients.rotateSecret(id: self.id) }
}
