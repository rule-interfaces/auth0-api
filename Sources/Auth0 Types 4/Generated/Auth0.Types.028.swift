public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScimConfigurationDefaultMappingResponseContent: Hashable, Sendable, JSON.Coded {
        public var mapping: [Auth0.ScimMappingItem]?

        public init(mapping: [Auth0.ScimMappingItem]? = nil) {
            self.mapping = mapping
        }
    }
}
