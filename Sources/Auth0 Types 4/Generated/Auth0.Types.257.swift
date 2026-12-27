public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldUrl: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let category: Auth0.FormFieldUrl.Category
        public let type: Auth0.FormFieldUrl.TypeValue
        public var config: Auth0.FormFieldUrlConfig?
        public var label: String?
        public var hint: String?
        public var required: Bool?
        public var sensitive: Bool?

        public init(id: String, config: Auth0.FormFieldUrlConfig? = nil, label: String? = nil, hint: String? = nil, required: Bool? = nil, sensitive: Bool? = nil) {
            self.id = id
            self.config = config
            self.label = label
            self.hint = hint
            self.required = required
            self.sensitive = sensitive
            self.category = .field
            self.type = .url
        }

        private init(
            id: String,
            category: Auth0.FormFieldUrl.Category,
            type: Auth0.FormFieldUrl.TypeValue,
            config: Auth0.FormFieldUrlConfig?,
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

extension Auth0.FormFieldUrl.Category {
    public var description: String { rawValue }
}

extension Auth0.FormFieldUrl.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormFieldUrl {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case field = "FIELD"
    }
}

extension Auth0.FormFieldUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url = "URL"
    }
}
