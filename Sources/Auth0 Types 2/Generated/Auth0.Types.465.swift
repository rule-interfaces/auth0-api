public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldChoiceConfigAllowOther: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var label: String?
        public var placeholder: String?

        public init(enabled: Bool? = nil, label: String? = nil, placeholder: String? = nil) {
            self.enabled = enabled
            self.label = label
            self.placeholder = placeholder
        }
    }
}
