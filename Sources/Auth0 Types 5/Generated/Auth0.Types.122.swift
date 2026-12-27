public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFlow: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FormFlow.TypeValue
        public var config: Auth0.FormFlowConfig
        public var coordinates: Auth0.FormNodeCoordinates?
        public var alias: String?

        public init(id: String, config: Auth0.FormFlowConfig, coordinates: Auth0.FormNodeCoordinates? = nil, alias: String? = nil) {
            self.id = id
            self.config = config
            self.coordinates = coordinates
            self.alias = alias
            self.type = .flow
        }

        private init(id: String, type: Auth0.FormFlow.TypeValue, config: Auth0.FormFlowConfig, coordinates: Auth0.FormNodeCoordinates?, alias: String?) {
            self.id = id
            self.type = type
            self.config = config
            self.coordinates = coordinates
            self.alias = alias
        }
    }
}

extension Auth0.FormFlow.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormFlow {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flow = "FLOW"
    }
}
