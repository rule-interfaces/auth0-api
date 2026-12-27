public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionUpdatedPreviousObject1OptionsOidcMetadata: Hashable, Sendable, JSON.Coded {
        public var authorizationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var idTokenSigningAlgValuesSupported: [String]
        public var issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var acrValuesSupported: [String]?
        public var claimTypesSupported: [String]?
        public var claimsLocalesSupported: [String]?
        public var claimsParameterSupported: Bool?
        public var claimsSupported: [String]?
        public var codeChallengeMethodsSupported: [String]?
        public var displayValuesSupported: [String]?
        public var dpopSigningAlgValuesSupported: [String]?
        public var endSessionEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var grantTypesSupported: [String]?
        public var idTokenEncryptionAlgValuesSupported: [String]?
        public var idTokenEncryptionEncValuesSupported: [String]?
        public var opPolicyUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var opTosUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var registrationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var requestObjectEncryptionAlgValuesSupported: [String]?
        public var requestObjectEncryptionEncValuesSupported: [String]?
        public var requestObjectSigningAlgValuesSupported: [String]?
        public var requestParameterSupported: Bool?
        public var requestUriParameterSupported: Bool?
        public var requireRequestUriRegistration: Bool?
        public var responseModesSupported: [String]?
        public var responseTypesSupported: [String]?
        public var scopesSupported: [String]?
        public var serviceDocumentation: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var subjectTypesSupported: [String]?
        public var tokenEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tokenEndpointAuthMethodsSupported: [String]?
        public var tokenEndpointAuthSigningAlgValuesSupported: [String]?
        public var uiLocalesSupported: [String]?
        public var userinfoEncryptionAlgValuesSupported: [String]?
        public var userinfoEncryptionEncValuesSupported: [String]?
        public var userinfoEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userinfoSigningAlgValuesSupported: [String]?

        public init(
            authorizationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            idTokenSigningAlgValuesSupported: [String],
            issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            acrValuesSupported: [String]? = nil,
            claimTypesSupported: [String]? = nil,
            claimsLocalesSupported: [String]? = nil,
            claimsParameterSupported: Bool? = nil,
            claimsSupported: [String]? = nil,
            codeChallengeMethodsSupported: [String]? = nil,
            displayValuesSupported: [String]? = nil,
            dpopSigningAlgValuesSupported: [String]? = nil,
            endSessionEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            grantTypesSupported: [String]? = nil,
            idTokenEncryptionAlgValuesSupported: [String]? = nil,
            idTokenEncryptionEncValuesSupported: [String]? = nil,
            opPolicyUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            opTosUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            registrationEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            requestObjectEncryptionAlgValuesSupported: [String]? = nil,
            requestObjectEncryptionEncValuesSupported: [String]? = nil,
            requestObjectSigningAlgValuesSupported: [String]? = nil,
            requestParameterSupported: Bool? = nil,
            requestUriParameterSupported: Bool? = nil,
            requireRequestUriRegistration: Bool? = nil,
            responseModesSupported: [String]? = nil,
            responseTypesSupported: [String]? = nil,
            scopesSupported: [String]? = nil,
            serviceDocumentation: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            subjectTypesSupported: [String]? = nil,
            tokenEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tokenEndpointAuthMethodsSupported: [String]? = nil,
            tokenEndpointAuthSigningAlgValuesSupported: [String]? = nil,
            uiLocalesSupported: [String]? = nil,
            userinfoEncryptionAlgValuesSupported: [String]? = nil,
            userinfoEncryptionEncValuesSupported: [String]? = nil,
            userinfoEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userinfoSigningAlgValuesSupported: [String]? = nil
        ) {
            self.authorizationEndpoint = authorizationEndpoint
            self.idTokenSigningAlgValuesSupported = idTokenSigningAlgValuesSupported
            self.issuer = issuer
            self.jwksUri = jwksUri
            self.acrValuesSupported = acrValuesSupported
            self.claimTypesSupported = claimTypesSupported
            self.claimsLocalesSupported = claimsLocalesSupported
            self.claimsParameterSupported = claimsParameterSupported
            self.claimsSupported = claimsSupported
            self.codeChallengeMethodsSupported = codeChallengeMethodsSupported
            self.displayValuesSupported = displayValuesSupported
            self.dpopSigningAlgValuesSupported = dpopSigningAlgValuesSupported
            self.endSessionEndpoint = endSessionEndpoint
            self.grantTypesSupported = grantTypesSupported
            self.idTokenEncryptionAlgValuesSupported = idTokenEncryptionAlgValuesSupported
            self.idTokenEncryptionEncValuesSupported = idTokenEncryptionEncValuesSupported
            self.opPolicyUri = opPolicyUri
            self.opTosUri = opTosUri
            self.registrationEndpoint = registrationEndpoint
            self.requestObjectEncryptionAlgValuesSupported = requestObjectEncryptionAlgValuesSupported
            self.requestObjectEncryptionEncValuesSupported = requestObjectEncryptionEncValuesSupported
            self.requestObjectSigningAlgValuesSupported = requestObjectSigningAlgValuesSupported
            self.requestParameterSupported = requestParameterSupported
            self.requestUriParameterSupported = requestUriParameterSupported
            self.requireRequestUriRegistration = requireRequestUriRegistration
            self.responseModesSupported = responseModesSupported
            self.responseTypesSupported = responseTypesSupported
            self.scopesSupported = scopesSupported
            self.serviceDocumentation = serviceDocumentation
            self.subjectTypesSupported = subjectTypesSupported
            self.tokenEndpoint = tokenEndpoint
            self.tokenEndpointAuthMethodsSupported = tokenEndpointAuthMethodsSupported
            self.tokenEndpointAuthSigningAlgValuesSupported = tokenEndpointAuthSigningAlgValuesSupported
            self.uiLocalesSupported = uiLocalesSupported
            self.userinfoEncryptionAlgValuesSupported = userinfoEncryptionAlgValuesSupported
            self.userinfoEncryptionEncValuesSupported = userinfoEncryptionEncValuesSupported
            self.userinfoEndpoint = userinfoEndpoint
            self.userinfoSigningAlgValuesSupported = userinfoSigningAlgValuesSupported
        }
    }
}
