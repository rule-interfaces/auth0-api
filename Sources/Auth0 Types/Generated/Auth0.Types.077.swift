public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserAttributeProfileTemplateResponseContent: Hashable, Sendable, JSON.Coded {
        public var userAttributeProfileTemplates: [Auth0.UserAttributeProfileTemplateItem]?

        public init(userAttributeProfileTemplates: [Auth0.UserAttributeProfileTemplateItem]? = nil) {
            self.userAttributeProfileTemplates = userAttributeProfileTemplates
        }
    }
}
