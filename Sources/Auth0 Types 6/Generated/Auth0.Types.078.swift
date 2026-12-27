public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserAttributeProfilesPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var userAttributeProfiles: [Auth0.UserAttributeProfile]?

        public init(next: String? = nil, userAttributeProfiles: [Auth0.UserAttributeProfile]? = nil) {
            self.next = next
            self.userAttributeProfiles = userAttributeProfiles
        }
    }
}
