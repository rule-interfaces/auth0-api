public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreatedPreviousObject1: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let strategy: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1.Strategy
        public var authentication: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1Authentication?
        public var connectedAccounts: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1ConnectedAccounts?
        public var displayName: String?
        public var enabledClients: [String]?
        public var isDomainConnection: Bool?
        public var metadata: JSON?
        public var realms: [String]?
        public var options: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1Options?
        public var showAsButton: Bool?

        @inline(never)
        public init(
            id: String,
            name: String,
            authentication: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1Authentication? = nil,
            connectedAccounts: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1ConnectedAccounts? = nil,
            displayName: String? = nil,
            enabledClients: [String]? = nil,
            isDomainConnection: Bool? = nil,
            metadata: JSON? = nil,
            realms: [String]? = nil,
            options: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1Options? = nil,
            showAsButton: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.authentication = authentication
            self.connectedAccounts = connectedAccounts
            self.displayName = displayName
            self.enabledClients = enabledClients
            self.isDomainConnection = isDomainConnection
            self.metadata = metadata
            self.realms = realms
            self.options = options
            self.showAsButton = showAsButton
            self.strategy = .okta
        }

        private init(
            id: String,
            name: String,
            strategy: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1.Strategy,
            authentication: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1Authentication?,
            connectedAccounts: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1ConnectedAccounts?,
            displayName: String?,
            enabledClients: [String]?,
            isDomainConnection: Bool?,
            metadata: JSON?,
            realms: [String]?,
            options: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1Options?,
            showAsButton: Bool?
        ) {
            self.id = id
            self.name = name
            self.strategy = strategy
            self.authentication = authentication
            self.connectedAccounts = connectedAccounts
            self.displayName = displayName
            self.enabledClients = enabledClients
            self.isDomainConnection = isDomainConnection
            self.metadata = metadata
            self.realms = realms
            self.options = options
            self.showAsButton = showAsButton
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1.Strategy {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1 {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okta
    }
}
