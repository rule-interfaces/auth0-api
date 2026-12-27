public import Auth0_Types_1
public import Auth0_Types_5
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVerifiableCredentialTemplateResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: String?
        public var dialect: String?
        public var presentation: Auth0.MdlPresentationRequest?
        public var customCertificateAuthority: String?
        public var wellKnownTrustedIssuers: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            name: String? = nil,
            type: String? = nil,
            dialect: String? = nil,
            presentation: Auth0.MdlPresentationRequest? = nil,
            customCertificateAuthority: String? = nil,
            wellKnownTrustedIssuers: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.dialect = dialect
            self.presentation = presentation
            self.customCertificateAuthority = customCertificateAuthority
            self.wellKnownTrustedIssuers = wellKnownTrustedIssuers
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.additional = additional
        }
    }
}
