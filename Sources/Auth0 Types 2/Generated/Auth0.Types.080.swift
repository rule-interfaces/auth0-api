public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    public enum PatchRateLimitPolicyConfigurationRequestContent: Hashable, Sendable, JSON.Coded {
        indirect case allow(Auth0.PatchRateLimitPolicyConfigurationRequestContent.Allow)
        indirect case object(Auth0.PatchRateLimitPolicyConfigurationRequestContent.Object)
        indirect case redirect(Auth0.PatchRateLimitPolicyConfigurationRequestContent.Redirect)
        case other(JSON)
    }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent.Allow.Action {
    public var description: String { rawValue }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent.Allow {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allow
    }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent.Object.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent.Object {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case log
        case other(String)
    }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent.Redirect.Action {
    public var description: String { rawValue }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent.Redirect {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redirect
    }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("redirect") { return .redirect(try Auth0.PatchRateLimitPolicyConfigurationRequestContent.Redirect.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("allow") { return .allow(try Auth0.PatchRateLimitPolicyConfigurationRequestContent.Allow.coder.parse(json: json)) }
                if json.isObject && Auth0.has(json, ["action", "limit"]) { return .object(try Auth0.PatchRateLimitPolicyConfigurationRequestContent.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allow(let value): try Auth0.PatchRateLimitPolicyConfigurationRequestContent.Allow.coder.json(value)
                case .object(let value): try Auth0.PatchRateLimitPolicyConfigurationRequestContent.Object.coder.json(value)
                case .redirect(let value): try Auth0.PatchRateLimitPolicyConfigurationRequestContent.Redirect.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public let action: Auth0.PatchRateLimitPolicyConfigurationRequestContent.Allow.Action

        public init() {
            self.action = .allow
        }

        private init(action: Auth0.PatchRateLimitPolicyConfigurationRequestContent.Allow.Action) {
            self.action = action
        }
    }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: Auth0.PatchRateLimitPolicyConfigurationRequestContent.Object.Action
        public var limit: Int64

        public init(action: Auth0.PatchRateLimitPolicyConfigurationRequestContent.Object.Action, limit: Int64) {
            self.action = action
            self.limit = limit
        }
    }
}

extension Auth0.PatchRateLimitPolicyConfigurationRequestContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public let action: Auth0.PatchRateLimitPolicyConfigurationRequestContent.Redirect.Action
        public var limit: Int64
        public var redirectUri: String

        public init(limit: Int64, redirectUri: String) {
            self.limit = limit
            self.redirectUri = redirectUri
            self.action = .redirect
        }

        private init(action: Auth0.PatchRateLimitPolicyConfigurationRequestContent.Redirect.Action, limit: Int64, redirectUri: String) {
            self.action = action
            self.limit = limit
            self.redirectUri = redirectUri
        }
    }
}
