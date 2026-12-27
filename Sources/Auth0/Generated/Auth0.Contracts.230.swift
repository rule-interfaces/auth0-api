public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path.Tenants {
    public struct Settings: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Tenants {
    public var settings: Auth0.Path.Tenants.Settings { .init(contract: contract) }
}

extension Auth0.Path.Tenants.Settings {
    public func get(fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.GetTenantSettingsResponseContent {
        try await self.contract.tenants.settings.get(Auth0Contracts4.Tenants.Settings.Request.GetQuery(fields: fields, includeFields: includeFields))
    }

    public func update(
        changePassword: Auth0.TenantSettingsPasswordPage? = nil,
        deviceFlow: Auth0.TenantSettingsDeviceFlow? = nil,
        guardianMfaPage: Auth0.TenantSettingsGuardianPage? = nil,
        defaultAudience: String? = nil,
        defaultDirectory: String? = nil,
        errorPage: Auth0.TenantSettingsErrorPage? = nil,
        defaultTokenQuota: Auth0.DefaultTokenQuota? = nil,
        flags: Auth0.TenantSettingsFlags? = nil,
        friendlyName: String? = nil,
        pictureUrl: String? = nil,
        supportEmail: String? = nil,
        supportUrl: String? = nil,
        allowedLogoutUrls: [String]? = nil,
        sessionLifetime: Int64? = nil,
        sessionLifetimeInMinutes: Int64? = nil,
        idleSessionLifetime: Int64? = nil,
        idleSessionLifetimeInMinutes: Int64? = nil,
        ephemeralSessionLifetime: Int64? = nil,
        idleEphemeralSessionLifetime: Int64? = nil,
        ephemeralSessionLifetimeInMinutes: Int64? = nil,
        idleEphemeralSessionLifetimeInMinutes: Int64? = nil,
        sandboxVersion: String? = nil,
        legacySandboxVersion: String? = nil,
        defaultRedirectionUri: String? = nil,
        enabledLocales: [Auth0Contracts4.Tenants.Settings.Request.Update.EnabledLocales]? = nil,
        accessToken: Auth0.ResourceServerAccessToken? = nil,
        securityHeaders: Auth0.TenantSettingsNullableSecurityHeaders? = nil,
        sessionCookie: Auth0.SessionCookieSchema? = nil,
        sessions: Auth0.TenantSettingsSessions? = nil,
        oidcLogout: Auth0.TenantOIDCLogoutSettings? = nil,
        customizeMfaInPostloginAction: Bool? = nil,
        allowOrganizationNameInAuthenticationApi: Bool? = nil,
        acrValuesSupported: [String]? = nil,
        mtls: Auth0.TenantSettingsMTLS? = nil,
        pushedAuthorizationRequestsSupported: Bool? = nil,
        authorizationResponseIssParameterSupported: Bool? = nil,
        dpopStrictRefreshTokenBinding: Bool? = nil,
        skipNonVerifiableCallbackUriConfirmationPrompt: Bool? = nil,
        resourceParameterProfile: Auth0Contracts4.Tenants.Settings.Request.Update.ResourceParameterProfile? = nil,
        clientIdMetadataDocumentSupported: Bool? = nil,
        enableAiGuide: Bool? = nil,
        phoneConsolidatedExperience: Bool? = nil,
        includeSessionMetadataInTenantLogs: Bool? = nil,
        dynamicClientRegistrationSecurityMode: Auth0Contracts4.Tenants.Settings.Request.Update.DynamicClientRegistrationSecurityMode? = nil,
        countryCodes: Auth0.TenantSettingsCountryCodes? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateTenantSettingsResponseContent {
        try await self.contract.tenants.settings.update(
            Auth0Contracts4.Tenants.Settings.Request.Update(
                changePassword: changePassword,
                deviceFlow: deviceFlow,
                guardianMfaPage: guardianMfaPage,
                defaultAudience: defaultAudience,
                defaultDirectory: defaultDirectory,
                errorPage: errorPage,
                defaultTokenQuota: defaultTokenQuota,
                flags: flags,
                friendlyName: friendlyName,
                pictureUrl: pictureUrl,
                supportEmail: supportEmail,
                supportUrl: supportUrl,
                allowedLogoutUrls: allowedLogoutUrls,
                sessionLifetime: sessionLifetime,
                sessionLifetimeInMinutes: sessionLifetimeInMinutes,
                idleSessionLifetime: idleSessionLifetime,
                idleSessionLifetimeInMinutes: idleSessionLifetimeInMinutes,
                ephemeralSessionLifetime: ephemeralSessionLifetime,
                idleEphemeralSessionLifetime: idleEphemeralSessionLifetime,
                ephemeralSessionLifetimeInMinutes: ephemeralSessionLifetimeInMinutes,
                idleEphemeralSessionLifetimeInMinutes: idleEphemeralSessionLifetimeInMinutes,
                sandboxVersion: sandboxVersion,
                legacySandboxVersion: legacySandboxVersion,
                defaultRedirectionUri: defaultRedirectionUri,
                enabledLocales: enabledLocales,
                accessToken: accessToken,
                securityHeaders: securityHeaders,
                sessionCookie: sessionCookie,
                sessions: sessions,
                oidcLogout: oidcLogout,
                customizeMfaInPostloginAction: customizeMfaInPostloginAction,
                allowOrganizationNameInAuthenticationApi: allowOrganizationNameInAuthenticationApi,
                acrValuesSupported: acrValuesSupported,
                mtls: mtls,
                pushedAuthorizationRequestsSupported: pushedAuthorizationRequestsSupported,
                authorizationResponseIssParameterSupported: authorizationResponseIssParameterSupported,
                dpopStrictRefreshTokenBinding: dpopStrictRefreshTokenBinding,
                skipNonVerifiableCallbackUriConfirmationPrompt: skipNonVerifiableCallbackUriConfirmationPrompt,
                resourceParameterProfile: resourceParameterProfile,
                clientIdMetadataDocumentSupported: clientIdMetadataDocumentSupported,
                enableAiGuide: enableAiGuide,
                phoneConsolidatedExperience: phoneConsolidatedExperience,
                includeSessionMetadataInTenantLogs: includeSessionMetadataInTenantLogs,
                dynamicClientRegistrationSecurityMode: dynamicClientRegistrationSecurityMode,
                countryCodes: countryCodes
            )
        )
    }
}
