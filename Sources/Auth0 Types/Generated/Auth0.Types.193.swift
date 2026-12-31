public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberAddedData: Hashable, Sendable, JSON.Coded {
        public var object: Auth0.EventStreamCloudEventGroupMemberAddedObject
        public var previousObject: Auth0.EventStreamCloudEventGroupMemberAddedPreviousObject?
        public var context: Auth0.EventStreamCloudEventContext?

        public init(
            object: Auth0.EventStreamCloudEventGroupMemberAddedObject,
            previousObject: Auth0.EventStreamCloudEventGroupMemberAddedPreviousObject? = nil,
            context: Auth0.EventStreamCloudEventContext? = nil
        ) {
            self.object = object
            self.previousObject = previousObject
            self.context = context
        }
    }
}
