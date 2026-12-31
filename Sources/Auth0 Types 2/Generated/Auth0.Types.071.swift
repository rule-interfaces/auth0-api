public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamPiiConfig: Hashable, Sendable, JSON.Coded {
        public var logFields: [Auth0.LogStreamPiiConfig.LogFields]
        public var method: Auth0.LogStreamPiiConfig.Method?
        public var algorithm: String?

        public init(logFields: [Auth0.LogStreamPiiConfig.LogFields], method: Auth0.LogStreamPiiConfig.Method? = nil, algorithm: String? = nil) {
            self.logFields = logFields
            self.method = method
            self.algorithm = algorithm
        }
    }
}

extension Auth0.LogStreamPiiConfig.LogFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_name": .firstName
            case "last_name": .lastName
            case "username": .username
            case "email": .email
            case "phone": .phone
            case "address": .address
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstName: "first_name"
        case .lastName: "last_name"
        case .username: "username"
        case .email: "email"
        case .phone: "phone"
        case .address: "address"
        case .other(let value): value
        }
    }
}

extension Auth0.LogStreamPiiConfig.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mask": .mask
            case "hash": .hash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mask: "mask"
        case .hash: "hash"
        case .other(let value): value
        }
    }
}

extension Auth0.LogStreamPiiConfig {
    public enum LogFields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstName
        case lastName
        case username
        case email
        case phone
        case address
        case other(String)
    }
}

extension Auth0.LogStreamPiiConfig {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mask
        case hash
        case other(String)
    }
}
