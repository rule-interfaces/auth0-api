public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CspPolicy: Hashable, Sendable, JSON.Coded {
        public var mode: Auth0.CspPolicy.Mode?
        public var directives: [String: [String]]?
        public var flags: [Auth0.CspPolicy.Flags]?
        public var reporting: Auth0.CspPolicyReporting?

        public init(mode: Auth0.CspPolicy.Mode? = nil, directives: [String: [String]]? = nil, flags: [Auth0.CspPolicy.Flags]? = nil, reporting: Auth0.CspPolicyReporting? = nil) {
            self.mode = mode
            self.directives = directives
            self.flags = flags
            self.reporting = reporting
        }
    }
}

extension Auth0.CspPolicy.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforcing": .enforcing
            case "reporting": .reporting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforcing: "enforcing"
        case .reporting: "reporting"
        case .other(let value): value
        }
    }
}

extension Auth0.CspPolicy.Flags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "upgrade-insecure-requests": .upgradeInsecureRequests
            case "block-all-mixed-content": .blockAllMixedContent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upgradeInsecureRequests: "upgrade-insecure-requests"
        case .blockAllMixedContent: "block-all-mixed-content"
        case .other(let value): value
        }
    }
}

extension Auth0.CspPolicy {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforcing
        case reporting
        case other(String)
    }
}

extension Auth0.CspPolicy {
    public enum Flags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upgradeInsecureRequests
        case blockAllMixedContent
        case other(String)
    }
}
