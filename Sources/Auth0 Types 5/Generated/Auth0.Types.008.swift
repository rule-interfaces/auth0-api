public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionTriggersResponseContent: Hashable, Sendable, JSON.Coded {
        public var triggers: [Auth0.ActionTrigger]?

        public init(triggers: [Auth0.ActionTrigger]? = nil) {
            self.triggers = triggers
        }
    }
}
