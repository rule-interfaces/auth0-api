public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestCustomDomainResponseContent: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var message: String?

        public init(success: Bool, message: String? = nil) {
            self.success = success
            self.message = message
        }
    }
}
