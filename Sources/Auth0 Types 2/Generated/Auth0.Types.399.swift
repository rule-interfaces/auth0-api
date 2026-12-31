public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldTextConfig: Hashable, Sendable, JSON.Coded {
        public var multiline: Bool?
        public var defaultValue: String?
        public var placeholder: String?
        public var minLength: Int64?
        public var maxLength: Int64?

        public init(multiline: Bool? = nil, defaultValue: String? = nil, placeholder: String? = nil, minLength: Int64? = nil, maxLength: Int64? = nil) {
            self.multiline = multiline
            self.defaultValue = defaultValue
            self.placeholder = placeholder
            self.minLength = minLength
            self.maxLength = maxLength
        }
    }
}
