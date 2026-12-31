public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgCreatedData: Hashable, Sendable, JSON.Coded {
        public var object: Auth0.EventStreamCloudEventOrgCreatedObject
        public var previousObject: Auth0.EventStreamCloudEventOrgCreatedPreviousObject?
        public var context: Auth0.EventStreamCloudEventContext?

        @inline(never)
        public init(
            object: Auth0.EventStreamCloudEventOrgCreatedObject,
            previousObject: Auth0.EventStreamCloudEventOrgCreatedPreviousObject? = nil,
            context: Auth0.EventStreamCloudEventContext? = nil
        ) {
            self.object = object
            self.previousObject = previousObject
            self.context = context
        }
    }
}
