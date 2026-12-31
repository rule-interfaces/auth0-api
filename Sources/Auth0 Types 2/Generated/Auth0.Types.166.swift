public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogSecurityContext: Hashable, Sendable, JSON.Coded {
        public var ja3: String?
        public var ja4: String?
        @Rest
        public var additional: [String: JSON]

        public init(ja3: String? = nil, ja4: String? = nil, additional: [String: JSON] = [:]) {
            self.ja3 = ja3
            self.ja4 = ja4
            self.additional = additional
        }
    }
}
