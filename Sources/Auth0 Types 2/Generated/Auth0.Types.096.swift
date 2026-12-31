public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsFlags: Hashable, Sendable, JSON.Coded {
        public var changePwdFlowV1: Bool?
        public var enableApisSection: Bool?
        public var disableImpersonation: Bool?
        public var enableClientConnections: Bool?
        public var enablePipeline2: Bool?
        public var allowLegacyDelegationGrantTypes: Bool?
        public var allowLegacyRoGrantTypes: Bool?
        public var allowLegacyTokeninfoEndpoint: Bool?
        public var enableLegacyProfile: Bool?
        public var enableIdtokenApi2: Bool?
        public var enablePublicSignupUserExistsError: Bool?
        public var enableSso: Bool?
        public var allowChangingEnableSso: Bool?
        public var disableClickjackProtectionHeaders: Bool?
        public var noDiscloseEnterpriseConnections: Bool?
        public var enforceClientAuthenticationOnPasswordlessStart: Bool?
        public var enableAdfsWaadEmailVerification: Bool?
        public var revokeRefreshTokenGrant: Bool?
        public var dashboardLogStreamsNext: Bool?
        public var dashboardInsightsView: Bool?
        public var disableFieldsMapFix: Bool?
        public var mfaShowFactorListOnEnrollment: Bool?
        public var removeAlgFromJwks: Bool?
        public var improvedSignupBotDetectionInClassic: Bool?
        public var genaiTrial: Bool?
        public var localResourceDiscovery: Bool?
        public var enableDynamicClientRegistration: Bool?
        public var disableManagementApiSmsObfuscation: Bool?
        public var trustAzureAdfsEmailVerifiedConnectionProperty: Bool?
        public var customDomainsProvisioning: Bool?

        public init(
            changePwdFlowV1: Bool? = nil,
            enableApisSection: Bool? = nil,
            disableImpersonation: Bool? = nil,
            enableClientConnections: Bool? = nil,
            enablePipeline2: Bool? = nil,
            allowLegacyDelegationGrantTypes: Bool? = nil,
            allowLegacyRoGrantTypes: Bool? = nil,
            allowLegacyTokeninfoEndpoint: Bool? = nil,
            enableLegacyProfile: Bool? = nil,
            enableIdtokenApi2: Bool? = nil,
            enablePublicSignupUserExistsError: Bool? = nil,
            enableSso: Bool? = nil,
            allowChangingEnableSso: Bool? = nil,
            disableClickjackProtectionHeaders: Bool? = nil,
            noDiscloseEnterpriseConnections: Bool? = nil,
            enforceClientAuthenticationOnPasswordlessStart: Bool? = nil,
            enableAdfsWaadEmailVerification: Bool? = nil,
            revokeRefreshTokenGrant: Bool? = nil,
            dashboardLogStreamsNext: Bool? = nil,
            dashboardInsightsView: Bool? = nil,
            disableFieldsMapFix: Bool? = nil,
            mfaShowFactorListOnEnrollment: Bool? = nil,
            removeAlgFromJwks: Bool? = nil,
            improvedSignupBotDetectionInClassic: Bool? = nil,
            genaiTrial: Bool? = nil,
            localResourceDiscovery: Bool? = nil,
            enableDynamicClientRegistration: Bool? = nil,
            disableManagementApiSmsObfuscation: Bool? = nil,
            trustAzureAdfsEmailVerifiedConnectionProperty: Bool? = nil,
            customDomainsProvisioning: Bool? = nil
        ) {
            self.changePwdFlowV1 = changePwdFlowV1
            self.enableApisSection = enableApisSection
            self.disableImpersonation = disableImpersonation
            self.enableClientConnections = enableClientConnections
            self.enablePipeline2 = enablePipeline2
            self.allowLegacyDelegationGrantTypes = allowLegacyDelegationGrantTypes
            self.allowLegacyRoGrantTypes = allowLegacyRoGrantTypes
            self.allowLegacyTokeninfoEndpoint = allowLegacyTokeninfoEndpoint
            self.enableLegacyProfile = enableLegacyProfile
            self.enableIdtokenApi2 = enableIdtokenApi2
            self.enablePublicSignupUserExistsError = enablePublicSignupUserExistsError
            self.enableSso = enableSso
            self.allowChangingEnableSso = allowChangingEnableSso
            self.disableClickjackProtectionHeaders = disableClickjackProtectionHeaders
            self.noDiscloseEnterpriseConnections = noDiscloseEnterpriseConnections
            self.enforceClientAuthenticationOnPasswordlessStart = enforceClientAuthenticationOnPasswordlessStart
            self.enableAdfsWaadEmailVerification = enableAdfsWaadEmailVerification
            self.revokeRefreshTokenGrant = revokeRefreshTokenGrant
            self.dashboardLogStreamsNext = dashboardLogStreamsNext
            self.dashboardInsightsView = dashboardInsightsView
            self.disableFieldsMapFix = disableFieldsMapFix
            self.mfaShowFactorListOnEnrollment = mfaShowFactorListOnEnrollment
            self.removeAlgFromJwks = removeAlgFromJwks
            self.improvedSignupBotDetectionInClassic = improvedSignupBotDetectionInClassic
            self.genaiTrial = genaiTrial
            self.localResourceDiscovery = localResourceDiscovery
            self.enableDynamicClientRegistration = enableDynamicClientRegistration
            self.disableManagementApiSmsObfuscation = disableManagementApiSmsObfuscation
            self.trustAzureAdfsEmailVerifiedConnectionProperty = trustAzureAdfsEmailVerifiedConnectionProperty
            self.customDomainsProvisioning = customDomainsProvisioning
        }
    }
}
