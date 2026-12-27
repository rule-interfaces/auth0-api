public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldNumberConfig: Hashable, Sendable, JSON.Coded {
        public var defaultValue: Double?
        public var placeholder: String?
        public var minValue: Double?
        public var maxValue: Double?

        public init(defaultValue: Double? = nil, placeholder: String? = nil, minValue: Double? = nil, maxValue: Double? = nil) {
            self.defaultValue = defaultValue
            self.placeholder = placeholder
            self.minValue = minValue
            self.maxValue = maxValue
        }
    }
}
