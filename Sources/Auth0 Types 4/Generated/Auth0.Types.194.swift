public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationRequiredParam: Hashable, Sendable, JSON.Coded {
        public var type: Auth0.IntegrationRequiredParam.TypeValue?
        public var name: String?
        public var required: Bool?
        public var optional: Bool?
        public var label: String?
        public var description: String?
        public var defaultValue: String?
        public var placeholder: String?
        public var options: [Auth0.IntegrationRequiredParamOption]?

        public init(
            type: Auth0.IntegrationRequiredParam.TypeValue? = nil,
            name: String? = nil,
            required: Bool? = nil,
            optional: Bool? = nil,
            label: String? = nil,
            description: String? = nil,
            defaultValue: String? = nil,
            placeholder: String? = nil,
            options: [Auth0.IntegrationRequiredParamOption]? = nil
        ) {
            self.type = type
            self.name = name
            self.required = required
            self.optional = optional
            self.label = label
            self.description = description
            self.defaultValue = defaultValue
            self.placeholder = placeholder
            self.options = options
        }
    }
}

extension Auth0.IntegrationRequiredParam.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "STRING": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .string: "STRING"
        case .other(let value): value
        }
    }
}

extension Auth0.IntegrationRequiredParam {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case string
        case other(String)
    }
}
