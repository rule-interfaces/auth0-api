public import Auth0_Types_1
public import Coder
import Coder_Macros
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionDeletedPreviousObject2Options: Hashable, Sendable, JSON.Coded {
        public var assertionDecryptionSettings: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2OptionsAssertionDecryptionSettings?
        public var cert: String?
        public var certRolloverNotification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("digestAlgorithm")
        public var digestAlgorithm: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.DigestAlgorithm?
        public var domainAliases: [String]?
        @Named("entityId")
        public var entityId: String?
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var idpinitiated: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2OptionsIdpinitiated?
        public var nonPersistentAttrs: [String]?
        @Named("protocolBinding")
        public var protocolBinding: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.ProtocolBinding?
        public var setUserRootAttributes: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.SetUserRootAttributes?
        @Named("signatureAlgorithm")
        public var signatureAlgorithm: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.SignatureAlgorithm?
        @Named("signInEndpoint")
        public var signInEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("signingCert")
        public var signingCert: String?
        @Named("signSAMLRequest")
        public var signSamlRequest: Bool?
        public var subject: JSON?
        public var tenantDomain: String?
        public var thumbprints: [String]?
        public var upstreamParams: JSON?
        public var debug: Bool?
        public var deflate: Bool?
        @Named("destinationUrl")
        public var destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("disableFieldsMapFix")
        public var disableFieldsMapFix: Bool?
        @Named("disableSignout")
        public var disableSignout: Bool?
        public var discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("fieldsMap")
        public var fieldsMap: JSON?
        @Named("fieldsMapJsonRaw")
        public var fieldsMapJsonRaw: String?
        public var globalTokenRevocationJwtIss: String?
        public var globalTokenRevocationJwtSub: String?
        @Named("metadataUrl")
        public var metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var oidcMetadata: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2OptionsOidcMetadata?
        @Named("recipientUrl")
        public var recipientUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("requestTemplate")
        public var requestTemplate: String?
        @Named("signOutEndpoint")
        public var signOutEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userIdAttribute: String?

        @inline(never)
        public init(
            assertionDecryptionSettings: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2OptionsAssertionDecryptionSettings? = nil,
            cert: String? = nil,
            certRolloverNotification: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            digestAlgorithm: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.DigestAlgorithm? = nil,
            domainAliases: [String]? = nil,
            entityId: String? = nil,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            iconUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            idpinitiated: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2OptionsIdpinitiated? = nil,
            nonPersistentAttrs: [String]? = nil,
            protocolBinding: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.ProtocolBinding? = nil,
            setUserRootAttributes: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.SetUserRootAttributes? = nil,
            signatureAlgorithm: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.SignatureAlgorithm? = nil,
            signInEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            signingCert: String? = nil,
            signSamlRequest: Bool? = nil,
            subject: JSON? = nil,
            tenantDomain: String? = nil,
            thumbprints: [String]? = nil,
            upstreamParams: JSON? = nil,
            debug: Bool? = nil,
            deflate: Bool? = nil,
            destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            disableFieldsMapFix: Bool? = nil,
            disableSignout: Bool? = nil,
            discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fieldsMap: JSON? = nil,
            fieldsMapJsonRaw: String? = nil,
            globalTokenRevocationJwtIss: String? = nil,
            globalTokenRevocationJwtSub: String? = nil,
            metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            oidcMetadata: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2OptionsOidcMetadata? = nil,
            recipientUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            requestTemplate: String? = nil,
            signOutEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userIdAttribute: String? = nil
        ) {
            self.assertionDecryptionSettings = assertionDecryptionSettings
            self.cert = cert
            self.certRolloverNotification = certRolloverNotification
            self.digestAlgorithm = digestAlgorithm
            self.domainAliases = domainAliases
            self.entityId = entityId
            self.expires = expires
            self.iconUrl = iconUrl
            self.idpinitiated = idpinitiated
            self.nonPersistentAttrs = nonPersistentAttrs
            self.protocolBinding = protocolBinding
            self.setUserRootAttributes = setUserRootAttributes
            self.signatureAlgorithm = signatureAlgorithm
            self.signInEndpoint = signInEndpoint
            self.signingCert = signingCert
            self.signSamlRequest = signSamlRequest
            self.subject = subject
            self.tenantDomain = tenantDomain
            self.thumbprints = thumbprints
            self.upstreamParams = upstreamParams
            self.debug = debug
            self.deflate = deflate
            self.destinationUrl = destinationUrl
            self.disableFieldsMapFix = disableFieldsMapFix
            self.disableSignout = disableSignout
            self.discoveryUrl = discoveryUrl
            self.fieldsMap = fieldsMap
            self.fieldsMapJsonRaw = fieldsMapJsonRaw
            self.globalTokenRevocationJwtIss = globalTokenRevocationJwtIss
            self.globalTokenRevocationJwtSub = globalTokenRevocationJwtSub
            self.metadataUrl = metadataUrl
            self.oidcMetadata = oidcMetadata
            self.recipientUrl = recipientUrl
            self.requestTemplate = requestTemplate
            self.signOutEndpoint = signOutEndpoint
            self.userIdAttribute = userIdAttribute
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.DigestAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sha1": .sha1
            case "sha256": .sha256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sha1: "sha1"
        case .sha256: "sha256"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.ProtocolBinding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "urn:oasis:names:tc:SAML:2.0:bindings:HTTP-POST": .urnOasisNamesTcSaml20BindingsHttpPost
            case "urn:oasis:names:tc:SAML:2.0:bindings:HTTP-Redirect": .urnOasisNamesTcSaml20BindingsHttpRedirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .urnOasisNamesTcSaml20BindingsHttpPost: "urn:oasis:names:tc:SAML:2.0:bindings:HTTP-POST"
        case .urnOasisNamesTcSaml20BindingsHttpRedirect: "urn:oasis:names:tc:SAML:2.0:bindings:HTTP-Redirect"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.SetUserRootAttributes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on_each_login": .onEachLogin
            case "on_first_login": .onFirstLogin
            case "never_on_login": .neverOnLogin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onEachLogin: "on_each_login"
        case .onFirstLogin: "on_first_login"
        case .neverOnLogin: "never_on_login"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options.SignatureAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rsa-sha1": .rsaSha1
            case "rsa-sha256": .rsaSha256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsaSha1: "rsa-sha1"
        case .rsaSha256: "rsa-sha256"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options {
    public enum DigestAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha1
        case sha256
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options {
    public enum ProtocolBinding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urnOasisNamesTcSaml20BindingsHttpPost
        case urnOasisNamesTcSaml20BindingsHttpRedirect
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options {
    public enum SetUserRootAttributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onEachLogin
        case onFirstLogin
        case neverOnLogin
        case other(String)
    }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject2Options {
    public enum SignatureAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsaSha1
        case rsaSha256
        case other(String)
    }
}
