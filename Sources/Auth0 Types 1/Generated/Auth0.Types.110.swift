public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceCredential: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var deviceName: String?
        public var deviceId: String?
        public var type: Auth0.DeviceCredential.TypeValue?
        public var userId: String?
        public var clientId: String?

        public init(id: String? = nil, deviceName: String? = nil, deviceId: String? = nil, type: Auth0.DeviceCredential.TypeValue? = nil, userId: String? = nil, clientId: String? = nil) {
            self.id = id
            self.deviceName = deviceName
            self.deviceId = deviceId
            self.type = type
            self.userId = userId
            self.clientId = clientId
        }
    }
}

extension Auth0.DeviceCredential.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public_key": .publicKey
            case "refresh_token": .refreshToken
            case "rotating_refresh_token": .rotatingRefreshToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .publicKey: "public_key"
        case .refreshToken: "refresh_token"
        case .rotatingRefreshToken: "rotating_refresh_token"
        case .other(let value): value
        }
    }
}

extension Auth0.DeviceCredential {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case publicKey
        case refreshToken
        case rotatingRefreshToken
        case other(String)
    }
}
