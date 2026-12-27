public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeviceCredentialsOffsetPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var start: Double?
        public var limit: Double?
        public var total: Double?
        public var deviceCredentials: [Auth0.DeviceCredential]?

        public init(start: Double? = nil, limit: Double? = nil, total: Double? = nil, deviceCredentials: [Auth0.DeviceCredential]? = nil) {
            self.start = start
            self.limit = limit
            self.total = total
            self.deviceCredentials = deviceCredentials
        }
    }
}
