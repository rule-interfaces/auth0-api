public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgUpdatedPreviousObjectBrandingColors: Hashable, Sendable, JSON.Coded {
        public var primary: String?
        public var pageBackground: String?

        public init(primary: String? = nil, pageBackground: String? = nil) {
            self.primary = primary
            self.pageBackground = pageBackground
        }
    }
}
