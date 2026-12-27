public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentEndsWithExpression: Hashable, Sendable, JSON.Coded {
        public var endsWith: [String]

        public init(endsWith: [String]) {
            self.endsWith = endsWith
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentExistsExpression: Hashable, Sendable, JSON.Coded {
        public var exists: Bool

        public init(exists: Bool) {
            self.exists = exists
        }
    }
}
