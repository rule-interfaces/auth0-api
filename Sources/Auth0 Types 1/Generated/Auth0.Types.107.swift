public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionsOIDCMetadata: Hashable, Sendable, JSON.Coded {
        public var issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var authorizationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tokenEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userinfoEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var registrationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var scopesSupported: [String]?
        public var responseModesSupported: [String]?
        public var responseTypesSupported: [String]?
        public var grantTypesSupported: [String]?
        public var acrValuesSupported: [String]?
        public var subjectTypesSupported: [String]?
        public var idTokenSigningAlgValuesSupported: [String]?
        public var idTokenEncryptionAlgValuesSupported: [String]?
        public var idTokenEncryptionEncValuesSupported: [String]?
        public var userinfoSigningAlgValuesSupported: [String]?
        public var userinfoEncryptionAlgValuesSupported: [String]?
        public var userinfoEncryptionEncValuesSupported: [String]?
        public var requestObjectSigningAlgValuesSupported: [String]?
        public var requestObjectEncryptionAlgValuesSupported: [String]?
        public var requestObjectEncryptionEncValuesSupported: [String]?
        public var tokenEndpointAuthMethodsSupported: [String]?
        public var tokenEndpointAuthSigningAlgValuesSupported: [String]?
        public var displayValuesSupported: [String]?
        public var claimTypesSupported: [String]?
        public var claimsSupported: [String]?
        public var serviceDocumentation: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var claimsLocalesSupported: [String]?
        public var uiLocalesSupported: [String]?
        public var claimsParameterSupported: Bool?
        public var requestParameterSupported: Bool?
        public var requestUriParameterSupported: Bool?
        public var requireRequestUriRegistration: Bool?
        public var opPolicyUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var opTosUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var endSessionEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pushedAuthorizationRequestEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var requirePushedAuthorizationRequests: Bool?
        public var dpopSigningAlgValuesSupported: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(
            issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            authorizationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tokenEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userinfoEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            registrationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            scopesSupported: [String]? = nil,
            responseModesSupported: [String]? = nil,
            responseTypesSupported: [String]? = nil,
            grantTypesSupported: [String]? = nil,
            acrValuesSupported: [String]? = nil,
            subjectTypesSupported: [String]? = nil,
            idTokenSigningAlgValuesSupported: [String]? = nil,
            idTokenEncryptionAlgValuesSupported: [String]? = nil,
            idTokenEncryptionEncValuesSupported: [String]? = nil,
            userinfoSigningAlgValuesSupported: [String]? = nil,
            userinfoEncryptionAlgValuesSupported: [String]? = nil,
            userinfoEncryptionEncValuesSupported: [String]? = nil,
            requestObjectSigningAlgValuesSupported: [String]? = nil,
            requestObjectEncryptionAlgValuesSupported: [String]? = nil,
            requestObjectEncryptionEncValuesSupported: [String]? = nil,
            tokenEndpointAuthMethodsSupported: [String]? = nil,
            tokenEndpointAuthSigningAlgValuesSupported: [String]? = nil,
            displayValuesSupported: [String]? = nil,
            claimTypesSupported: [String]? = nil,
            claimsSupported: [String]? = nil,
            serviceDocumentation: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            claimsLocalesSupported: [String]? = nil,
            uiLocalesSupported: [String]? = nil,
            claimsParameterSupported: Bool? = nil,
            requestParameterSupported: Bool? = nil,
            requestUriParameterSupported: Bool? = nil,
            requireRequestUriRegistration: Bool? = nil,
            opPolicyUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            opTosUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            endSessionEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pushedAuthorizationRequestEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            requirePushedAuthorizationRequests: Bool? = nil,
            dpopSigningAlgValuesSupported: [String]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.issuer = issuer
            self.authorizationEndpoint = authorizationEndpoint
            self.tokenEndpoint = tokenEndpoint
            self.userinfoEndpoint = userinfoEndpoint
            self.jwksUri = jwksUri
            self.registrationEndpoint = registrationEndpoint
            self.scopesSupported = scopesSupported
            self.responseModesSupported = responseModesSupported
            self.responseTypesSupported = responseTypesSupported
            self.grantTypesSupported = grantTypesSupported
            self.acrValuesSupported = acrValuesSupported
            self.subjectTypesSupported = subjectTypesSupported
            self.idTokenSigningAlgValuesSupported = idTokenSigningAlgValuesSupported
            self.idTokenEncryptionAlgValuesSupported = idTokenEncryptionAlgValuesSupported
            self.idTokenEncryptionEncValuesSupported = idTokenEncryptionEncValuesSupported
            self.userinfoSigningAlgValuesSupported = userinfoSigningAlgValuesSupported
            self.userinfoEncryptionAlgValuesSupported = userinfoEncryptionAlgValuesSupported
            self.userinfoEncryptionEncValuesSupported = userinfoEncryptionEncValuesSupported
            self.requestObjectSigningAlgValuesSupported = requestObjectSigningAlgValuesSupported
            self.requestObjectEncryptionAlgValuesSupported = requestObjectEncryptionAlgValuesSupported
            self.requestObjectEncryptionEncValuesSupported = requestObjectEncryptionEncValuesSupported
            self.tokenEndpointAuthMethodsSupported = tokenEndpointAuthMethodsSupported
            self.tokenEndpointAuthSigningAlgValuesSupported = tokenEndpointAuthSigningAlgValuesSupported
            self.displayValuesSupported = displayValuesSupported
            self.claimTypesSupported = claimTypesSupported
            self.claimsSupported = claimsSupported
            self.serviceDocumentation = serviceDocumentation
            self.claimsLocalesSupported = claimsLocalesSupported
            self.uiLocalesSupported = uiLocalesSupported
            self.claimsParameterSupported = claimsParameterSupported
            self.requestParameterSupported = requestParameterSupported
            self.requestUriParameterSupported = requestUriParameterSupported
            self.requireRequestUriRegistration = requireRequestUriRegistration
            self.opPolicyUri = opPolicyUri
            self.opTosUri = opTosUri
            self.endSessionEndpoint = endSessionEndpoint
            self.pushedAuthorizationRequestEndpoint = pushedAuthorizationRequestEndpoint
            self.requirePushedAuthorizationRequests = requirePushedAuthorizationRequests
            self.dpopSigningAlgValuesSupported = dpopSigningAlgValuesSupported
            self.additional = additional
        }
    }
}
