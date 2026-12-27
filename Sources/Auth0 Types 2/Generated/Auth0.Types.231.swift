public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentContainsExpression: Hashable, Sendable, JSON.Coded {
        public var contains: [String]

        public init(contains: [String]) {
            self.contains = contains
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentStartsWithExpression: Hashable, Sendable, JSON.Coded {
        public var startsWith: [String]

        public init(startsWith: [String]) {
            self.startsWith = startsWith
        }
    }
}
