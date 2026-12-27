public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionUsernameValidationOptions: Hashable, Sendable, JSON.Coded {
        public var min: Int64
        public var max: Int64

        public init(min: Int64, max: Int64) {
            self.min = min
            self.max = max
        }
    }
}
