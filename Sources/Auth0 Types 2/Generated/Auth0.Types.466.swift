public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldFileConfigStorage: Hashable, Sendable, JSON.Coded {
        public var type: Auth0.FormFieldFileConfigStorage.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(type: Auth0.FormFieldFileConfigStorage.TypeValue, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension Auth0.FormFieldFileConfigStorage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANAGED": .managed
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "MANAGED"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Auth0.FormFieldFileConfigStorage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case custom
        case other(String)
    }
}
