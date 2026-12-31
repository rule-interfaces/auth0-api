public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileCrossAppAccessResourceApp: Hashable, Sendable, JSON.Coded {
        public var status: Auth0.ConnectionProfileCrossAppAccessResourceAppStatus

        public init(status: Auth0.ConnectionProfileCrossAppAccessResourceAppStatus) {
            self.status = status
        }
    }
}
