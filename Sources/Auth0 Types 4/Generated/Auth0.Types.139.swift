public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionActorMetadata: Hashable, Sendable, JSON.Coded {
        public var sub: String
        @Rest
        public var additional: [String: Auth0.SessionActorClaimValue]

        public init(sub: String, additional: [String: Auth0.SessionActorClaimValue] = [:]) {
            self.sub = sub
            self.additional = additional
        }
    }
}
