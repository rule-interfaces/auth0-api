public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormRouter: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FormRouter.TypeValue
        public var coordinates: Auth0.FormNodeCoordinates?
        public var alias: String?
        public var config: Auth0.FormRouterConfig?

        public init(id: String, coordinates: Auth0.FormNodeCoordinates? = nil, alias: String? = nil, config: Auth0.FormRouterConfig? = nil) {
            self.id = id
            self.coordinates = coordinates
            self.alias = alias
            self.config = config
            self.type = .router
        }

        private init(id: String, type: Auth0.FormRouter.TypeValue, coordinates: Auth0.FormNodeCoordinates?, alias: String?, config: Auth0.FormRouterConfig?) {
            self.id = id
            self.type = type
            self.coordinates = coordinates
            self.alias = alias
            self.config = config
        }
    }
}

extension Auth0.FormRouter.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case router = "ROUTER"
    }
}
