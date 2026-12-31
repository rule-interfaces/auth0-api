public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldDateConfig: Hashable, Sendable, JSON.Coded {
        public var format: Auth0.FormFieldDateConfig.Format?
        public var defaultValue: String?

        public init(format: Auth0.FormFieldDateConfig.Format? = nil, defaultValue: String? = nil) {
            self.format = format
            self.defaultValue = defaultValue
        }
    }
}

extension Auth0.FormFieldDateConfig.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATE": .date
            case "TIME": .time
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .date: "DATE"
        case .time: "TIME"
        case .other(let value): value
        }
    }
}

extension Auth0.FormFieldDateConfig {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case date
        case time
        case other(String)
    }
}
