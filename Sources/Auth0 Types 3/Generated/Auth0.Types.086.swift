public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventContextRequest: Hashable, Sendable, JSON.Coded {
        public var geo: Auth0.EventStreamCloudEventContextRequestGeo
        public var hostname: String
        public var ip: String
        public var method: String
        public var userAgent: String
        public var customDomain: String?

        public init(geo: Auth0.EventStreamCloudEventContextRequestGeo, hostname: String, ip: String, method: String, userAgent: String, customDomain: String? = nil) {
            self.geo = geo
            self.hostname = hostname
            self.ip = ip
            self.method = method
            self.userAgent = userAgent
            self.customDomain = customDomain
        }
    }
}
