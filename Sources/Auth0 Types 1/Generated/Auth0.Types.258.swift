public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreatedPreviousObject1OptionsConnectionSettings: Hashable, Sendable, JSON.Coded {
        public var pkce: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1OptionsConnectionSettings.Pkce?

        public init(pkce: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1OptionsConnectionSettings.Pkce? = nil) {
            self.pkce = pkce
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1OptionsConnectionSettings.Pkce {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "S256": .s256
            case "plain": .plain
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .s256: "S256"
        case .plain: "plain"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1OptionsConnectionSettings {
    public enum Pkce: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case s256
        case plain
        case disabled
        case other(String)
    }
}
