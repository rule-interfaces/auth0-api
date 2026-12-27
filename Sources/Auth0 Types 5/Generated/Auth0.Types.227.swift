public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldBoolean: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let category: Auth0.FormFieldBoolean.Category
        public let type: Auth0.FormFieldBoolean.TypeValue
        public var config: Auth0.FormFieldBooleanConfig
        public var label: String?
        public var hint: String?
        public var required: Bool?
        public var sensitive: Bool?

        public init(id: String, config: Auth0.FormFieldBooleanConfig, label: String? = nil, hint: String? = nil, required: Bool? = nil, sensitive: Bool? = nil) {
            self.id = id
            self.config = config
            self.label = label
            self.hint = hint
            self.required = required
            self.sensitive = sensitive
            self.category = .field
            self.type = .boolean
        }

        private init(
            id: String,
            category: Auth0.FormFieldBoolean.Category,
            type: Auth0.FormFieldBoolean.TypeValue,
            config: Auth0.FormFieldBooleanConfig,
            label: String?,
            hint: String?,
            required: Bool?,
            sensitive: Bool?
        ) {
            self.id = id
            self.category = category
            self.type = type
            self.config = config
            self.label = label
            self.hint = hint
            self.required = required
            self.sensitive = sensitive
        }
    }
}

extension Auth0.FormFieldBoolean.Category {
    public var description: String { rawValue }
}

extension Auth0.FormFieldBoolean.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormFieldBoolean {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case field = "FIELD"
    }
}

extension Auth0.FormFieldBoolean {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean = "BOOLEAN"
    }
}
