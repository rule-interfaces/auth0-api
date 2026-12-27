public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserBlocksByIdentifierResponseContent: Hashable, Sendable, JSON.Coded {
        public var blockedFor: [Auth0.UserBlockIdentifier]?

        public init(blockedFor: [Auth0.UserBlockIdentifier]? = nil) {
            self.blockedFor = blockedFor
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserBlocksResponseContent: Hashable, Sendable, JSON.Coded {
        public var blockedFor: [Auth0.UserBlockIdentifier]?

        public init(blockedFor: [Auth0.UserBlockIdentifier]? = nil) {
            self.blockedFor = blockedFor
        }
    }
}
