public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupRoleDeletedData: Hashable, Sendable, JSON.Coded {
        public var object: Auth0.EventStreamCloudEventGroupRoleDeletedObject
        public var previousObject: Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObject?
        public var context: Auth0.EventStreamCloudEventContext?

        public init(
            object: Auth0.EventStreamCloudEventGroupRoleDeletedObject,
            previousObject: Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObject? = nil,
            context: Auth0.EventStreamCloudEventContext? = nil
        ) {
            self.object = object
            self.previousObject = previousObject
            self.context = context
        }
    }
}
