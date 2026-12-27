public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSemVer: Hashable, Sendable, JSON.Coded {
        public var major: Int64?
        public var minor: Int64?

        public init(major: Int64? = nil, minor: Int64? = nil) {
            self.major = major
            self.minor = minor
        }
    }
}
