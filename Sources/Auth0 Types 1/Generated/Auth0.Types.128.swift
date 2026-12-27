public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionUpstreamValue: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}
