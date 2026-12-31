public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTenantSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var changePassword: Auth0.TenantSettingsPasswordPage?
        public var guardianMfaPage: Auth0.TenantSettingsGuardianPage?
        public var defaultAudience: String?
        public var defaultDirectory: String?
        public var errorPage: Auth0.TenantSettingsErrorPage?
        public var deviceFlow: Auth0.TenantSettingsDeviceFlow?
        public var defaultTokenQuota: Auth0.DefaultTokenQuota?
        public var flags: Auth0.TenantSettingsFlags?
        public var friendlyName: String?
        public var pictureUrl: String?
        public var supportEmail: String?
        public var supportUrl: String?
        public var allowedLogoutUrls: [String]?
        public var sessionLifetime: Double?
        public var idleSessionLifetime: Double?
        public var ephemeralSessionLifetime: Double?
        public var idleEphemeralSessionLifetime: Double?
        public var sandboxVersion: String?
        public var legacySandboxVersion: String?
        public var sandboxVersionsAvailable: [String]?
        public var defaultRedirectionUri: String?
        public var enabledLocales: [Auth0.UpdateTenantSettingsResponseContent.EnabledLocales]?
        public var accessToken: Auth0.ResourceServerAccessToken?
        public var securityHeaders: Auth0.TenantSettingsNullableSecurityHeaders?
        public var sessionCookie: Auth0.SessionCookieSchema?
        public var sessions: Auth0.TenantSettingsSessions?
        public var oidcLogout: Auth0.TenantOIDCLogoutSettings?
        public var allowOrganizationNameInAuthenticationApi: Bool?
        public var customizeMfaInPostloginAction: Bool?
        public var acrValuesSupported: [String]?
        public var mtls: Auth0.TenantSettingsMTLS?
        public var pushedAuthorizationRequestsSupported: Bool?
        public var authorizationResponseIssParameterSupported: Bool?
        public var dpopStrictRefreshTokenBinding: Bool?
        public var skipNonVerifiableCallbackUriConfirmationPrompt: Bool?
        public var resourceParameterProfile: Auth0.UpdateTenantSettingsResponseContent.ResourceParameterProfile?
        public var clientIdMetadataDocumentSupported: Bool?
        public var phoneConsolidatedExperience: Bool?
        public var enableAiGuide: Bool?
        public var includeSessionMetadataInTenantLogs: Bool?
        public var dynamicClientRegistrationSecurityMode: Auth0.UpdateTenantSettingsResponseContent.DynamicClientRegistrationSecurityMode?
        public var countryCodes: Auth0.TenantSettingsCountryCodesResponse?

        @inline(never)
        public init(
            changePassword: Auth0.TenantSettingsPasswordPage? = nil,
            guardianMfaPage: Auth0.TenantSettingsGuardianPage? = nil,
            defaultAudience: String? = nil,
            defaultDirectory: String? = nil,
            errorPage: Auth0.TenantSettingsErrorPage? = nil,
            deviceFlow: Auth0.TenantSettingsDeviceFlow? = nil,
            defaultTokenQuota: Auth0.DefaultTokenQuota? = nil,
            flags: Auth0.TenantSettingsFlags? = nil,
            friendlyName: String? = nil,
            pictureUrl: String? = nil,
            supportEmail: String? = nil,
            supportUrl: String? = nil,
            allowedLogoutUrls: [String]? = nil,
            sessionLifetime: Double? = nil,
            idleSessionLifetime: Double? = nil,
            ephemeralSessionLifetime: Double? = nil,
            idleEphemeralSessionLifetime: Double? = nil,
            sandboxVersion: String? = nil,
            legacySandboxVersion: String? = nil,
            sandboxVersionsAvailable: [String]? = nil,
            defaultRedirectionUri: String? = nil,
            enabledLocales: [Auth0.UpdateTenantSettingsResponseContent.EnabledLocales]? = nil,
            accessToken: Auth0.ResourceServerAccessToken? = nil,
            securityHeaders: Auth0.TenantSettingsNullableSecurityHeaders? = nil,
            sessionCookie: Auth0.SessionCookieSchema? = nil,
            sessions: Auth0.TenantSettingsSessions? = nil,
            oidcLogout: Auth0.TenantOIDCLogoutSettings? = nil,
            allowOrganizationNameInAuthenticationApi: Bool? = nil,
            customizeMfaInPostloginAction: Bool? = nil,
            acrValuesSupported: [String]? = nil,
            mtls: Auth0.TenantSettingsMTLS? = nil,
            pushedAuthorizationRequestsSupported: Bool? = nil,
            authorizationResponseIssParameterSupported: Bool? = nil,
            dpopStrictRefreshTokenBinding: Bool? = nil,
            skipNonVerifiableCallbackUriConfirmationPrompt: Bool? = nil,
            resourceParameterProfile: Auth0.UpdateTenantSettingsResponseContent.ResourceParameterProfile? = nil,
            clientIdMetadataDocumentSupported: Bool? = nil,
            phoneConsolidatedExperience: Bool? = nil,
            enableAiGuide: Bool? = nil,
            includeSessionMetadataInTenantLogs: Bool? = nil,
            dynamicClientRegistrationSecurityMode: Auth0.UpdateTenantSettingsResponseContent.DynamicClientRegistrationSecurityMode? = nil,
            countryCodes: Auth0.TenantSettingsCountryCodesResponse? = nil
        ) {
            self.changePassword = changePassword
            self.guardianMfaPage = guardianMfaPage
            self.defaultAudience = defaultAudience
            self.defaultDirectory = defaultDirectory
            self.errorPage = errorPage
            self.deviceFlow = deviceFlow
            self.defaultTokenQuota = defaultTokenQuota
            self.flags = flags
            self.friendlyName = friendlyName
            self.pictureUrl = pictureUrl
            self.supportEmail = supportEmail
            self.supportUrl = supportUrl
            self.allowedLogoutUrls = allowedLogoutUrls
            self.sessionLifetime = sessionLifetime
            self.idleSessionLifetime = idleSessionLifetime
            self.ephemeralSessionLifetime = ephemeralSessionLifetime
            self.idleEphemeralSessionLifetime = idleEphemeralSessionLifetime
            self.sandboxVersion = sandboxVersion
            self.legacySandboxVersion = legacySandboxVersion
            self.sandboxVersionsAvailable = sandboxVersionsAvailable
            self.defaultRedirectionUri = defaultRedirectionUri
            self.enabledLocales = enabledLocales
            self.accessToken = accessToken
            self.securityHeaders = securityHeaders
            self.sessionCookie = sessionCookie
            self.sessions = sessions
            self.oidcLogout = oidcLogout
            self.allowOrganizationNameInAuthenticationApi = allowOrganizationNameInAuthenticationApi
            self.customizeMfaInPostloginAction = customizeMfaInPostloginAction
            self.acrValuesSupported = acrValuesSupported
            self.mtls = mtls
            self.pushedAuthorizationRequestsSupported = pushedAuthorizationRequestsSupported
            self.authorizationResponseIssParameterSupported = authorizationResponseIssParameterSupported
            self.dpopStrictRefreshTokenBinding = dpopStrictRefreshTokenBinding
            self.skipNonVerifiableCallbackUriConfirmationPrompt = skipNonVerifiableCallbackUriConfirmationPrompt
            self.resourceParameterProfile = resourceParameterProfile
            self.clientIdMetadataDocumentSupported = clientIdMetadataDocumentSupported
            self.phoneConsolidatedExperience = phoneConsolidatedExperience
            self.enableAiGuide = enableAiGuide
            self.includeSessionMetadataInTenantLogs = includeSessionMetadataInTenantLogs
            self.dynamicClientRegistrationSecurityMode = dynamicClientRegistrationSecurityMode
            self.countryCodes = countryCodes
        }
    }
}

extension Auth0.UpdateTenantSettingsResponseContent.EnabledLocales {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "am": .am
            case "ar": .ar
            case "ar-EG": .arEg
            case "ar-SA": .arSa
            case "az": .az
            case "bg": .bg
            case "bn": .bn
            case "bs": .bs
            case "ca-ES": .caEs
            case "cnr": .cnr
            case "cs": .cs
            case "cy": .cy
            case "da": .da
            case "de": .de
            case "el": .el
            case "en": .en
            case "en-CA": .enCa
            case "es": .es
            case "es-419": .es419
            case "es-AR": .esAr
            case "es-MX": .esMx
            case "et": .et
            case "eu-ES": .euEs
            case "fa": .fa
            case "fi": .fi
            case "fr": .fr
            case "fr-CA": .frCa
            case "fr-FR": .frFr
            case "gl-ES": .glEs
            case "gu": .gu
            case "he": .he
            case "hi": .hi
            case "hr": .hr
            case "hu": .hu
            case "hy": .hy
            case "id": .id
            case "is": .`is`
            case "it": .it
            case "ja": .ja
            case "ka": .ka
            case "kk": .kk
            case "kn": .kn
            case "ko": .ko
            case "lt": .lt
            case "lv": .lv
            case "mk": .mk
            case "ml": .ml
            case "mn": .mn
            case "mr": .mr
            case "ms": .ms
            case "my": .my
            case "nb": .nb
            case "nl": .nl
            case "nn": .nn
            case "no": .no
            case "pa": .pa
            case "pl": .pl
            case "pt": .pt
            case "pt-BR": .ptBr
            case "pt-PT": .ptPt
            case "ro": .ro
            case "ru": .ru
            case "sk": .sk
            case "sl": .sl
            case "so": .so
            case "sq": .sq
            case "sr": .sr
            case "sv": .sv
            case "sw": .sw
            case "ta": .ta
            case "te": .te
            case "th": .th
            case "tl": .tl
            case "tr": .tr
            case "uk": .uk
            case "ur": .ur
            case "vi": .vi
            case "zgh": .zgh
            case "zh-CN": .zhCn
            case "zh-HK": .zhHk
            case "zh-MO": .zhMo
            case "zh-TW": .zhTw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .am: "am"
        case .ar: "ar"
        case .arEg: "ar-EG"
        case .arSa: "ar-SA"
        case .az: "az"
        case .bg: "bg"
        case .bn: "bn"
        case .bs: "bs"
        case .caEs: "ca-ES"
        case .cnr: "cnr"
        case .cs: "cs"
        case .cy: "cy"
        case .da: "da"
        case .de: "de"
        case .el: "el"
        case .en: "en"
        case .enCa: "en-CA"
        case .es: "es"
        case .es419: "es-419"
        case .esAr: "es-AR"
        case .esMx: "es-MX"
        case .et: "et"
        case .euEs: "eu-ES"
        case .fa: "fa"
        case .fi: "fi"
        case .fr: "fr"
        case .frCa: "fr-CA"
        case .frFr: "fr-FR"
        case .glEs: "gl-ES"
        case .gu: "gu"
        case .he: "he"
        case .hi: "hi"
        case .hr: "hr"
        case .hu: "hu"
        case .hy: "hy"
        case .id: "id"
        case .`is`: "is"
        case .it: "it"
        case .ja: "ja"
        case .ka: "ka"
        case .kk: "kk"
        case .kn: "kn"
        case .ko: "ko"
        case .lt: "lt"
        case .lv: "lv"
        case .mk: "mk"
        case .ml: "ml"
        case .mn: "mn"
        case .mr: "mr"
        case .ms: "ms"
        case .my: "my"
        case .nb: "nb"
        case .nl: "nl"
        case .nn: "nn"
        case .no: "no"
        case .pa: "pa"
        case .pl: "pl"
        case .pt: "pt"
        case .ptBr: "pt-BR"
        case .ptPt: "pt-PT"
        case .ro: "ro"
        case .ru: "ru"
        case .sk: "sk"
        case .sl: "sl"
        case .so: "so"
        case .sq: "sq"
        case .sr: "sr"
        case .sv: "sv"
        case .sw: "sw"
        case .ta: "ta"
        case .te: "te"
        case .th: "th"
        case .tl: "tl"
        case .tr: "tr"
        case .uk: "uk"
        case .ur: "ur"
        case .vi: "vi"
        case .zgh: "zgh"
        case .zhCn: "zh-CN"
        case .zhHk: "zh-HK"
        case .zhMo: "zh-MO"
        case .zhTw: "zh-TW"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateTenantSettingsResponseContent.ResourceParameterProfile {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audience": .audience
            case "compatibility": .compatibility
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audience: "audience"
        case .compatibility: "compatibility"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateTenantSettingsResponseContent.DynamicClientRegistrationSecurityMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "permissive": .permissive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .permissive: "permissive"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateTenantSettingsResponseContent {
    public enum EnabledLocales: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case am
        case ar
        case arEg
        case arSa
        case az
        case bg
        case bn
        case bs
        case caEs
        case cnr
        case cs
        case cy
        case da
        case de
        case el
        case en
        case enCa
        case es
        case es419
        case esAr
        case esMx
        case et
        case euEs
        case fa
        case fi
        case fr
        case frCa
        case frFr
        case glEs
        case gu
        case he
        case hi
        case hr
        case hu
        case hy
        case id
        case `is`
        case it
        case ja
        case ka
        case kk
        case kn
        case ko
        case lt
        case lv
        case mk
        case ml
        case mn
        case mr
        case ms
        case my
        case nb
        case nl
        case nn
        case no
        case pa
        case pl
        case pt
        case ptBr
        case ptPt
        case ro
        case ru
        case sk
        case sl
        case so
        case sq
        case sr
        case sv
        case sw
        case ta
        case te
        case th
        case tl
        case tr
        case uk
        case ur
        case vi
        case zgh
        case zhCn
        case zhHk
        case zhMo
        case zhTw
        case other(String)
    }
}

extension Auth0.UpdateTenantSettingsResponseContent {
    public enum ResourceParameterProfile: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audience
        case compatibility
        case other(String)
    }
}

extension Auth0.UpdateTenantSettingsResponseContent {
    public enum DynamicClientRegistrationSecurityMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case permissive
        case other(String)
    }
}
