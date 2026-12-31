public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRuleResponseContent: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?
        public var enabled: Bool?
        public var script: String?
        public var order: Double?
        public var stage: String?

        public init(name: String? = nil, id: String? = nil, enabled: Bool? = nil, script: String? = nil, order: Double? = nil, stage: String? = nil) {
            self.name = name
            self.id = id
            self.enabled = enabled
            self.script = script
            self.order = order
            self.stage = stage
        }
    }
}
