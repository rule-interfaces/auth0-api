public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobImportUserError: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var path: String?
        @Rest
        public var additional: [String: JSON]

        public init(code: String? = nil, message: String? = nil, path: String? = nil, additional: [String: JSON] = [:]) {
            self.code = code
            self.message = message
            self.path = path
            self.additional = additional
        }
    }
}
