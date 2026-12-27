public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientRefreshTokenConfiguration: Hashable, Sendable, JSON.Coded {
        public var rotationType: Auth0.ClientRefreshTokenConfiguration.RotationType
        public var expirationType: Auth0.ClientRefreshTokenConfiguration.ExpirationType
        public var leeway: Int64?
        public var tokenLifetime: Int64?
        public var infiniteTokenLifetime: Bool?
        public var idleTokenLifetime: Int64?
        public var infiniteIdleTokenLifetime: Bool?
        public var policies: [Auth0.ClientRefreshTokenPolicy]?

        public init(
            rotationType: Auth0.ClientRefreshTokenConfiguration.RotationType,
            expirationType: Auth0.ClientRefreshTokenConfiguration.ExpirationType,
            leeway: Int64? = nil,
            tokenLifetime: Int64? = nil,
            infiniteTokenLifetime: Bool? = nil,
            idleTokenLifetime: Int64? = nil,
            infiniteIdleTokenLifetime: Bool? = nil,
            policies: [Auth0.ClientRefreshTokenPolicy]? = nil
        ) {
            self.rotationType = rotationType
            self.expirationType = expirationType
            self.leeway = leeway
            self.tokenLifetime = tokenLifetime
            self.infiniteTokenLifetime = infiniteTokenLifetime
            self.idleTokenLifetime = idleTokenLifetime
            self.infiniteIdleTokenLifetime = infiniteIdleTokenLifetime
            self.policies = policies
        }
    }
}

extension Auth0.ClientRefreshTokenConfiguration.RotationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rotating": .rotating
            case "non-rotating": .nonRotating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rotating: "rotating"
        case .nonRotating: "non-rotating"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientRefreshTokenConfiguration.ExpirationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "expiring": .expiring
            case "non-expiring": .nonExpiring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expiring: "expiring"
        case .nonExpiring: "non-expiring"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientRefreshTokenConfiguration {
    public enum RotationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rotating
        case nonRotating
        case other(String)
    }
}

extension Auth0.ClientRefreshTokenConfiguration {
    public enum ExpirationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expiring
        case nonExpiring
        case other(String)
    }
}
