public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagConfigParam: Hashable, Sendable, JSON.Coded {
        public var type: Auth0.FeatureFlagConfigParam.TypeValue
        public var value: JSON
        public var description: String?

        public init(type: Auth0.FeatureFlagConfigParam.TypeValue, value: JSON, description: String? = nil) {
            self.type = type
            self.value = value
            self.description = description
        }
    }
}

extension Auth0.FeatureFlagConfigParam.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "boolean": .boolean
            case "number": .number
            case "array": .array
            case "object": .object
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .boolean: "boolean"
        case .number: "number"
        case .array: "array"
        case .object: "object"
        case .other(let value): value
        }
    }
}

extension Auth0.FeatureFlagConfigParam {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case number
        case array
        case object
        case other(String)
    }
}
