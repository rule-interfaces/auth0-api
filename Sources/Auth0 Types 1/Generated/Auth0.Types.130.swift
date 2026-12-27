public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordOptionsDictionary: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var custom: [String]?
        public var `default`: Auth0.ConnectionPasswordOptionsDictionary.Default?

        public init(active: Bool? = nil, custom: [String]? = nil, default: Auth0.ConnectionPasswordOptionsDictionary.Default? = nil) {
            self.active = active
            self.custom = custom
            self.`default` = `default`
        }
    }
}

extension Auth0.ConnectionPasswordOptionsDictionary.Default {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en_10k": .en10K
            case "en_100k": .en100K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .en10K: "en_10k"
        case .en100K: "en_100k"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionPasswordOptionsDictionary {
    public enum Default: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en10K
        case en100K
        case other(String)
    }
}
