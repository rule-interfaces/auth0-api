public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSendgridSendEmailParamsPerson: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String?

        public init(email: String, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
