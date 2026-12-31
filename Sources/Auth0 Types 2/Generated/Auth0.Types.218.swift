public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpCustomHeader: Hashable, Sendable, JSON.Coded {
        public var header: String?
        public var value: String?
        @Rest
        public var additional: [String: JSON]

        public init(header: String? = nil, value: String? = nil, additional: [String: JSON] = [:]) {
            self.header = header
            self.value = value
            self.additional = additional
        }
    }
}
