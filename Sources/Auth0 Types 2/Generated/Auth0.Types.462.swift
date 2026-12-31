public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldBooleanConfigOptions: Hashable, Sendable, JSON.Coded {
        public var `true`: String?
        public var `false`: String?

        public init(true: String? = nil, false: String? = nil) {
            self.`true` = `true`
            self.`false` = `false`
        }
    }
}
