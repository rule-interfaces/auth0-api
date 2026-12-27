public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateUserAttributeProfileResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var userId: Auth0.UserAttributeProfileUserId?
        public var userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties]?

        public init(
            id: String? = nil,
            name: String? = nil,
            userId: Auth0.UserAttributeProfileUserId? = nil,
            userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties]? = nil
        ) {
            self.id = id
            self.name = name
            self.userId = userId
            self.userAttributes = userAttributes
        }
    }
}
