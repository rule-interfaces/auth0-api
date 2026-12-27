public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionCookieSchema: Hashable, Sendable, JSON.Coded {
        public var mode: Auth0.SessionCookieSchema.Mode

        public init(mode: Auth0.SessionCookieSchema.Mode) {
            self.mode = mode
        }
    }
}

extension Auth0.SessionCookieSchema.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "persistent": .persistent
            case "non-persistent": .nonPersistent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .persistent: "persistent"
        case .nonPersistent: "non-persistent"
        case .other(let value): value
        }
    }
}

extension Auth0.SessionCookieSchema {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case persistent
        case nonPersistent
        case other(String)
    }
}
