import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSAML: Hashable, Sendable, JSON.Coded {
        public var mappings: JSON?
        public var audience: String?
        public var recipient: String?
        @Named("createUpnClaim")
        public var createUpnClaim: Bool?
        @Named("mapUnknownClaimsAsIs")
        public var mapUnknownClaimsAsIs: Bool?
        @Named("passthroughClaimsWithNoMapping")
        public var passthroughClaimsWithNoMapping: Bool?
        @Named("mapIdentities")
        public var mapIdentities: Bool?
        @Named("signatureAlgorithm")
        public var signatureAlgorithm: String?
        @Named("digestAlgorithm")
        public var digestAlgorithm: String?
        public var issuer: String?
        public var destination: String?
        @Named("lifetimeInSeconds")
        public var lifetimeInSeconds: Int64?
        @Named("signResponse")
        public var signResponse: Bool?
        @Named("nameIdentifierFormat")
        public var nameIdentifierFormat: String?
        @Named("nameIdentifierProbes")
        public var nameIdentifierProbes: [String]?
        @Named("authnContextClassRef")
        public var authnContextClassRef: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            mappings: JSON? = nil,
            audience: String? = nil,
            recipient: String? = nil,
            createUpnClaim: Bool? = nil,
            mapUnknownClaimsAsIs: Bool? = nil,
            passthroughClaimsWithNoMapping: Bool? = nil,
            mapIdentities: Bool? = nil,
            signatureAlgorithm: String? = nil,
            digestAlgorithm: String? = nil,
            issuer: String? = nil,
            destination: String? = nil,
            lifetimeInSeconds: Int64? = nil,
            signResponse: Bool? = nil,
            nameIdentifierFormat: String? = nil,
            nameIdentifierProbes: [String]? = nil,
            authnContextClassRef: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.mappings = mappings
            self.audience = audience
            self.recipient = recipient
            self.createUpnClaim = createUpnClaim
            self.mapUnknownClaimsAsIs = mapUnknownClaimsAsIs
            self.passthroughClaimsWithNoMapping = passthroughClaimsWithNoMapping
            self.mapIdentities = mapIdentities
            self.signatureAlgorithm = signatureAlgorithm
            self.digestAlgorithm = digestAlgorithm
            self.issuer = issuer
            self.destination = destination
            self.lifetimeInSeconds = lifetimeInSeconds
            self.signResponse = signResponse
            self.nameIdentifierFormat = nameIdentifierFormat
            self.nameIdentifierProbes = nameIdentifierProbes
            self.authnContextClassRef = authnContextClassRef
            self.additional = additional
        }
    }
}
