public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFeatureFlagsResponseContent: Hashable, Sendable, JSON.Coded {
        public var featureFlags: [Auth0.FeatureFlag]
        public var next: String?

        public init(featureFlags: [Auth0.FeatureFlag], next: String? = nil) {
            self.featureFlags = featureFlags
            self.next = next
        }
    }
}
