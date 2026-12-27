public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogResponseContent: Hashable, Sendable, JSON.Coded {
        public var date: Auth0.LogDate?
        public var type: String?
        public var description: String?
        public var connection: String?
        public var connectionId: String?
        public var clientId: String?
        public var clientName: String?
        public var ip: String?
        public var hostname: String?
        public var userId: String?
        public var userName: String?
        public var audience: String?
        public var scope: String?
        public var strategy: String?
        public var strategyType: String?
        public var logId: String?
        @Named("isMobile")
        public var isMobile: Bool?
        public var details: JSON?
        public var userAgent: String?
        public var securityContext: Auth0.LogSecurityContext?
        public var locationInfo: Auth0.LogLocationInfo?
        @Rest
        public var additional: [String: JSON]

        public init(
            date: Auth0.LogDate? = nil,
            type: String? = nil,
            description: String? = nil,
            connection: String? = nil,
            connectionId: String? = nil,
            clientId: String? = nil,
            clientName: String? = nil,
            ip: String? = nil,
            hostname: String? = nil,
            userId: String? = nil,
            userName: String? = nil,
            audience: String? = nil,
            scope: String? = nil,
            strategy: String? = nil,
            strategyType: String? = nil,
            logId: String? = nil,
            isMobile: Bool? = nil,
            details: JSON? = nil,
            userAgent: String? = nil,
            securityContext: Auth0.LogSecurityContext? = nil,
            locationInfo: Auth0.LogLocationInfo? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.date = date
            self.type = type
            self.description = description
            self.connection = connection
            self.connectionId = connectionId
            self.clientId = clientId
            self.clientName = clientName
            self.ip = ip
            self.hostname = hostname
            self.userId = userId
            self.userName = userName
            self.audience = audience
            self.scope = scope
            self.strategy = strategy
            self.strategyType = strategyType
            self.logId = logId
            self.isMobile = isMobile
            self.details = details
            self.userAgent = userAgent
            self.securityContext = securityContext
            self.locationInfo = locationInfo
            self.additional = additional
        }
    }
}
