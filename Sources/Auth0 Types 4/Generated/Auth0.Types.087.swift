public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionModuleAction: Hashable, Sendable, JSON.Coded {
        public var actionId: String?
        public var actionName: String?
        public var moduleVersionId: String?
        public var moduleVersionNumber: Int64?
        public var supportedTriggers: [Auth0.ActionTrigger]?

        public init(actionId: String? = nil, actionName: String? = nil, moduleVersionId: String? = nil, moduleVersionNumber: Int64? = nil, supportedTriggers: [Auth0.ActionTrigger]? = nil) {
            self.actionId = actionId
            self.actionName = actionName
            self.moduleVersionId = moduleVersionId
            self.moduleVersionNumber = moduleVersionNumber
            self.supportedTriggers = supportedTriggers
        }
    }
}
