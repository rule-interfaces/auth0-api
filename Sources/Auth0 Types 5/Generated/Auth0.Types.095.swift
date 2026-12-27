public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentNotMatchConditions: Hashable, Sendable, JSON.Coded {
        public var clientId: Auth0.SegmentMatchExpression?
        public var connection: Auth0.SegmentMatchExpression?
        public var connectionType: Auth0.SegmentMatchExpression?
        public var organizationId: Auth0.SegmentMatchExpression?
        public var domain: Auth0.SegmentMatchExpression?
        public var deviceType: Auth0.SegmentMatchExpression?
        public var browser: Auth0.SegmentMatchExpression?
        public var platform: Auth0.SegmentMatchExpression?
        public var userAgent: Auth0.SegmentMatchExpression?
        public var country: Auth0.SegmentMatchExpression?
        public var region: Auth0.SegmentMatchExpression?
        @Rest
        public var additional: [String: JSON]

        public init(
            clientId: Auth0.SegmentMatchExpression? = nil,
            connection: Auth0.SegmentMatchExpression? = nil,
            connectionType: Auth0.SegmentMatchExpression? = nil,
            organizationId: Auth0.SegmentMatchExpression? = nil,
            domain: Auth0.SegmentMatchExpression? = nil,
            deviceType: Auth0.SegmentMatchExpression? = nil,
            browser: Auth0.SegmentMatchExpression? = nil,
            platform: Auth0.SegmentMatchExpression? = nil,
            userAgent: Auth0.SegmentMatchExpression? = nil,
            country: Auth0.SegmentMatchExpression? = nil,
            region: Auth0.SegmentMatchExpression? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.clientId = clientId
            self.connection = connection
            self.connectionType = connectionType
            self.organizationId = organizationId
            self.domain = domain
            self.deviceType = deviceType
            self.browser = browser
            self.platform = platform
            self.userAgent = userAgent
            self.country = country
            self.region = region
            self.additional = additional
        }
    }
}
