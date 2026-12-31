public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormNodeCoordinates: Hashable, Sendable, JSON.Coded {
        public var x: Int64
        public var y: Int64

        public init(x: Int64, y: Int64) {
            self.x = x
            self.y = y
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormEndingNodeRedirection: Hashable, Sendable, JSON.Coded {
        public var target: String
        public var delay: Int64?

        public init(target: String, delay: Int64? = nil) {
            self.target = target
            self.delay = delay
        }
    }
}
