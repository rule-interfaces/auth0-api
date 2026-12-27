public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateHookResponseContent: Hashable, Sendable, JSON.Coded {
        @Named("triggerId")
        public var triggerId: String?
        public var id: String?
        public var name: String?
        public var enabled: Bool?
        public var script: String?
        public var dependencies: [String: String]?

        public init(triggerId: String? = nil, id: String? = nil, name: String? = nil, enabled: Bool? = nil, script: String? = nil, dependencies: [String: String]? = nil) {
            self.triggerId = triggerId
            self.id = id
            self.name = name
            self.enabled = enabled
            self.script = script
            self.dependencies = dependencies
        }
    }
}
