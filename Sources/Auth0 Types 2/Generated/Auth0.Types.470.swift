public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldPaymentConfigFieldProperties: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var placeholder: String?

        public init(label: String? = nil, placeholder: String? = nil) {
            self.label = label
            self.placeholder = placeholder
        }
    }
}
