public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionCookieMetadata: Hashable, Sendable, JSON.Coded {
        public var mode: Auth0.SessionCookieMetadata.Mode?
        @Rest
        public var additional: [String: JSON]

        public init(mode: Auth0.SessionCookieMetadata.Mode? = nil, additional: [String: JSON] = [:]) {
            self.mode = mode
            self.additional = additional
        }
    }
}

extension Auth0.SessionCookieMetadata.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "non-persistent": .nonPersistent
            case "persistent": .persistent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonPersistent: "non-persistent"
        case .persistent: "persistent"
        case .other(let value): value
        }
    }
}

extension Auth0.SessionCookieMetadata {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonPersistent
        case persistent
        case other(String)
    }
}
