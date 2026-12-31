public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionUpdatedObject0: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let strategy: Auth0.EventStreamCloudEventConnectionUpdatedObject0.Strategy
        public var authentication: Auth0.EventStreamCloudEventConnectionUpdatedObject0Authentication?
        public var displayName: String?
        public var enabledClients: [String]?
        public var isDomainConnection: Bool?
        public var metadata: JSON?
        public var realms: [String]?
        public var connectedAccounts: Auth0.EventStreamCloudEventConnectionUpdatedObject0ConnectedAccounts?
        public var options: Auth0.EventStreamCloudEventConnectionUpdatedObject0Options?
        public var showAsButton: Bool?

        @inline(never)
        public init(
            id: String,
            name: String,
            authentication: Auth0.EventStreamCloudEventConnectionUpdatedObject0Authentication? = nil,
            displayName: String? = nil,
            enabledClients: [String]? = nil,
            isDomainConnection: Bool? = nil,
            metadata: JSON? = nil,
            realms: [String]? = nil,
            connectedAccounts: Auth0.EventStreamCloudEventConnectionUpdatedObject0ConnectedAccounts? = nil,
            options: Auth0.EventStreamCloudEventConnectionUpdatedObject0Options? = nil,
            showAsButton: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.authentication = authentication
            self.displayName = displayName
            self.enabledClients = enabledClients
            self.isDomainConnection = isDomainConnection
            self.metadata = metadata
            self.realms = realms
            self.connectedAccounts = connectedAccounts
            self.options = options
            self.showAsButton = showAsButton
            self.strategy = .oidc
        }

        private init(
            id: String,
            name: String,
            strategy: Auth0.EventStreamCloudEventConnectionUpdatedObject0.Strategy,
            authentication: Auth0.EventStreamCloudEventConnectionUpdatedObject0Authentication?,
            displayName: String?,
            enabledClients: [String]?,
            isDomainConnection: Bool?,
            metadata: JSON?,
            realms: [String]?,
            connectedAccounts: Auth0.EventStreamCloudEventConnectionUpdatedObject0ConnectedAccounts?,
            options: Auth0.EventStreamCloudEventConnectionUpdatedObject0Options?,
            showAsButton: Bool?
        ) {
            self.id = id
            self.name = name
            self.strategy = strategy
            self.authentication = authentication
            self.displayName = displayName
            self.enabledClients = enabledClients
            self.isDomainConnection = isDomainConnection
            self.metadata = metadata
            self.realms = realms
            self.connectedAccounts = connectedAccounts
            self.options = options
            self.showAsButton = showAsButton
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedObject0.Strategy {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventConnectionUpdatedObject0 {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}
