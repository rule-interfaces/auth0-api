public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributeProfileTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var userId: Auth0.UserAttributeProfileUserId?
        public var userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties]?

        public init(name: String? = nil, userId: Auth0.UserAttributeProfileUserId? = nil, userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties]? = nil) {
            self.name = name
            self.userId = userId
            self.userAttributes = userAttributes
        }
    }
}
