public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldCustomConfig: Hashable, Sendable, JSON.Coded {
        public var schema: JSON
        public var code: String
        public var css: String?
        public var params: [String: String]?

        public init(schema: JSON, code: String, css: String? = nil, params: [String: String]? = nil) {
            self.schema = schema
            self.code = code
            self.css = css
            self.params = params
        }
    }
}
