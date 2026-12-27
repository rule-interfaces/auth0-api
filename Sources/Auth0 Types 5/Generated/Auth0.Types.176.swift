public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgCreatedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?
        public var displayName: String?
        public var metadata: JSON?
        public var branding: Auth0.EventStreamCloudEventOrgCreatedPreviousObjectBranding?

        public init(id: String, name: String? = nil, displayName: String? = nil, metadata: JSON? = nil, branding: Auth0.EventStreamCloudEventOrgCreatedPreviousObjectBranding? = nil) {
            self.id = id
            self.name = name
            self.displayName = displayName
            self.metadata = metadata
            self.branding = branding
        }
    }
}
