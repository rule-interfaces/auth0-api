public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectionHttpApiKeySetup: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FlowsVaultConnectionHttpApiKeySetup.TypeValue
        public var name: String
        public var value: String
        public var `in`: Auth0.FlowsVaultConnectionHttpApiKeySetup.In

        public init(name: String, value: String, in: Auth0.FlowsVaultConnectionHttpApiKeySetup.In) {
            self.name = name
            self.value = value
            self.`in` = `in`
            self.type = .apiKey
        }

        private init(type: Auth0.FlowsVaultConnectionHttpApiKeySetup.TypeValue, name: String, value: String, in: Auth0.FlowsVaultConnectionHttpApiKeySetup.In) {
            self.type = type
            self.name = name
            self.value = value
            self.`in` = `in`
        }
    }
}

extension Auth0.FlowsVaultConnectionHttpApiKeySetup.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowsVaultConnectionHttpApiKeySetup.In {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HEADER": .header
            case "QUERY": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "HEADER"
        case .query: "QUERY"
        case .other(let value): value
        }
    }
}

extension Auth0.FlowsVaultConnectionHttpApiKeySetup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "API_KEY"
    }
}

extension Auth0.FlowsVaultConnectionHttpApiKeySetup {
    public enum In: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case query
        case other(String)
    }
}
