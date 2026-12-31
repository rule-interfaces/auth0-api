public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileTemplateItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var displayName: String?
        public var template: Auth0.ConnectionProfileTemplate?

        @inline(never)
        public init(id: String? = nil, displayName: String? = nil, template: Auth0.ConnectionProfileTemplate? = nil) {
            self.id = id
            self.displayName = displayName
            self.template = template
        }
    }
}
