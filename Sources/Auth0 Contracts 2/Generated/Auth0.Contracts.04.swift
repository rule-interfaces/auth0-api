public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
public import Coder
import Coder_Macros
public import Domain
public import Form
import Form_Domain
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
public import JSON_Macros

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomDomains: CustomDomains.Interface, Sendable {
        public protocol Interface {
            var `default`: Auth0Contracts2.CustomDomains.Default { get }
            func list(_ query: Auth0Contracts2.CustomDomains.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListCustomDomainsResponseContent
            func create(_ request: Auth0Contracts2.CustomDomains.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateCustomDomainResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetCustomDomainResponseContent
            func update(id: String, _ request: Auth0Contracts2.CustomDomains.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateCustomDomainResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func test(id: String) async throws(Auth0.Failure) -> Auth0.TestCustomDomainResponseContent
            func verify(id: String) async throws(Auth0.Failure) -> Auth0.VerifyCustomDomainResponseContent
        }
    }
}

extension Auth0Contracts2.CustomDomains: HTTP.Interface {}

extension Auth0Contracts2.CustomDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/custom-domains"
        HTTP.Query.form(Auth0Contracts2.CustomDomains.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.CustomDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/custom-domains"
        HTTP.Body.json(Auth0Contracts2.CustomDomains.Request.Create.self)
    }
}

extension Auth0Contracts2.CustomDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/custom-domains/default")
        "api/v2/custom-domains"
        \.id
    }
}

extension Auth0Contracts2.CustomDomains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("api/v2/custom-domains/default")
        "api/v2/custom-domains"
        \.id
        HTTP.Body.json(Auth0Contracts2.CustomDomains.Request.Update.self)
    }
}

extension Auth0Contracts2.CustomDomains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/custom-domains"
        \.id
    }
}

extension Auth0Contracts2.CustomDomains.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/custom-domains"
        \.id
        "test"
    }
}

extension Auth0Contracts2.CustomDomains.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/custom-domains"
        \.id
        "verify"
    }
}

extension Auth0Contracts2.CustomDomains {
    public enum Request {}
}

extension Auth0Contracts2.CustomDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var take: Int64?
        public var from: String?
        public var q: String?
        public var fields: String?
        public var includeFields: Bool?
        public var sort: String?

        public init(take: Int64? = nil, from: String? = nil, q: String? = nil, fields: String? = nil, includeFields: Bool? = nil, sort: String? = nil) {
            self.take = take
            self.from = from
            self.q = q
            self.fields = fields
            self.includeFields = includeFields
            self.sort = sort
        }
    }
}

extension Auth0Contracts2.CustomDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: Auth0Contracts2.CustomDomains.Request.Create.TypeValue
        @Absent(Auth0Contracts2.CustomDomains.Request.Create.VerificationMethod.txt)
        public let verificationMethod: Auth0Contracts2.CustomDomains.Request.Create.VerificationMethod
        @Absent(Auth0Contracts2.CustomDomains.Request.Create.TlsPolicy.recommended)
        public let tlsPolicy: Auth0Contracts2.CustomDomains.Request.Create.TlsPolicy
        public var customClientIpHeader: Auth0Contracts2.CustomDomains.Request.Create.CustomClientIpHeader?
        public var domainMetadata: [String: String]?
        public var relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>?

        public init(
            domain: String,
            type: Auth0Contracts2.CustomDomains.Request.Create.TypeValue,
            customClientIpHeader: Auth0Contracts2.CustomDomains.Request.Create.CustomClientIpHeader? = nil,
            domainMetadata: [String: String]? = nil,
            relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>? = nil
        ) {
            self.domain = domain
            self.type = type
            self.customClientIpHeader = customClientIpHeader
            self.domainMetadata = domainMetadata
            self.relyingPartyIdentifier = relyingPartyIdentifier
            self.verificationMethod = .txt
            self.tlsPolicy = .recommended
        }

        private init(
            domain: String,
            type: Auth0Contracts2.CustomDomains.Request.Create.TypeValue,
            verificationMethod: Auth0Contracts2.CustomDomains.Request.Create.VerificationMethod,
            tlsPolicy: Auth0Contracts2.CustomDomains.Request.Create.TlsPolicy,
            customClientIpHeader: Auth0Contracts2.CustomDomains.Request.Create.CustomClientIpHeader?,
            domainMetadata: [String: String]?,
            relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>?
        ) {
            self.domain = domain
            self.type = type
            self.verificationMethod = verificationMethod
            self.tlsPolicy = tlsPolicy
            self.customClientIpHeader = customClientIpHeader
            self.domainMetadata = domainMetadata
            self.relyingPartyIdentifier = relyingPartyIdentifier
        }
    }
}

extension Auth0Contracts2.CustomDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Absent(Auth0Contracts2.CustomDomains.Request.Update.TlsPolicy.recommended)
        public let tlsPolicy: Auth0Contracts2.CustomDomains.Request.Update.TlsPolicy
        public var customClientIpHeader: Auth0Contracts2.CustomDomains.Request.Update.CustomClientIpHeader?
        public var domainMetadata: [String: String]?
        public var relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>?

        public init(
            customClientIpHeader: Auth0Contracts2.CustomDomains.Request.Update.CustomClientIpHeader? = nil,
            domainMetadata: [String: String]? = nil,
            relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>? = nil
        ) {
            self.customClientIpHeader = customClientIpHeader
            self.domainMetadata = domainMetadata
            self.relyingPartyIdentifier = relyingPartyIdentifier
            self.tlsPolicy = .recommended
        }

        private init(
            tlsPolicy: Auth0Contracts2.CustomDomains.Request.Update.TlsPolicy,
            customClientIpHeader: Auth0Contracts2.CustomDomains.Request.Update.CustomClientIpHeader?,
            domainMetadata: [String: String]?,
            relyingPartyIdentifier: Coder::Coder.Text<Domain::Domain>?
        ) {
            self.tlsPolicy = tlsPolicy
            self.customClientIpHeader = customClientIpHeader
            self.domainMetadata = domainMetadata
            self.relyingPartyIdentifier = relyingPartyIdentifier
        }
    }
}

extension Auth0Contracts2.CustomDomains.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auth0_managed_certs": .auth0ManagedCerts
            case "self_managed_certs": .selfManagedCerts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auth0ManagedCerts: "auth0_managed_certs"
        case .selfManagedCerts: "self_managed_certs"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.CustomDomains.Request.Create.VerificationMethod {
    public var description: String { rawValue }
}

extension Auth0Contracts2.CustomDomains.Request.Create.TlsPolicy {
    public var description: String { rawValue }
}

extension Auth0Contracts2.CustomDomains.Request.Create.CustomClientIpHeader {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true-client-ip": .trueClientIp
            case "cf-connecting-ip": .cfConnectingIp
            case "x-forwarded-for": .xForwardedFor
            case "x-azure-clientip": .xAzureClientip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trueClientIp: "true-client-ip"
        case .cfConnectingIp: "cf-connecting-ip"
        case .xForwardedFor: "x-forwarded-for"
        case .xAzureClientip: "x-azure-clientip"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.CustomDomains.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auth0ManagedCerts
        case selfManagedCerts
        case other(String)
    }
}

extension Auth0Contracts2.CustomDomains.Request.Create {
    public enum VerificationMethod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case txt
    }
}

extension Auth0Contracts2.CustomDomains.Request.Create {
    public enum TlsPolicy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommended
    }
}

extension Auth0Contracts2.CustomDomains.Request.Create {
    public enum CustomClientIpHeader: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trueClientIp
        case cfConnectingIp
        case xForwardedFor
        case xAzureClientip
        case other(String)
    }
}

extension Auth0Contracts2.CustomDomains.Request.Update.TlsPolicy {
    public var description: String { rawValue }
}

extension Auth0Contracts2.CustomDomains.Request.Update.CustomClientIpHeader {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true-client-ip": .trueClientIp
            case "cf-connecting-ip": .cfConnectingIp
            case "x-forwarded-for": .xForwardedFor
            case "x-azure-clientip": .xAzureClientip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trueClientIp: "true-client-ip"
        case .cfConnectingIp: "cf-connecting-ip"
        case .xForwardedFor: "x-forwarded-for"
        case .xAzureClientip: "x-azure-clientip"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.CustomDomains.Request.Update {
    public enum TlsPolicy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommended
    }
}

extension Auth0Contracts2.CustomDomains.Request.Update {
    public enum CustomClientIpHeader: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trueClientIp
        case cfConnectingIp
        case xForwardedFor
        case xAzureClientip
        case other(String)
    }
}
