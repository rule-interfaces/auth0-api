public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobErrorResponseContent: Hashable, Sendable, JSON.Coded {
        public var user: JSON?
        public var errors: [Auth0.GetJobImportUserError]?

        public init(user: JSON? = nil, errors: [Auth0.GetJobImportUserError]? = nil) {
            self.user = user
            self.errors = errors
        }
    }
}
