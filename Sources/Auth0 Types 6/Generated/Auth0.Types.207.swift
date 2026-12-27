public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleDeletedData: Hashable, Sendable, JSON.Coded {
        public var object: Auth0.EventStreamCloudEventOrgMemberRoleDeletedObject
        public var previousObject: Auth0.EventStreamCloudEventOrgMemberRoleDeletedPreviousObject?
        public var context: Auth0.EventStreamCloudEventContext?

        public init(
            object: Auth0.EventStreamCloudEventOrgMemberRoleDeletedObject,
            previousObject: Auth0.EventStreamCloudEventOrgMemberRoleDeletedPreviousObject? = nil,
            context: Auth0.EventStreamCloudEventContext? = nil
        ) {
            self.object = object
            self.previousObject = previousObject
            self.context = context
        }
    }
}
