public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionDeletedPreviousObject7: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let strategy: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7.Strategy
        public var authentication: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7Authentication?
        public var connectedAccounts: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7ConnectedAccounts?
        public var displayName: String?
        public var enabledClients: [String]?
        public var isDomainConnection: Bool?
        public var metadata: JSON?
        public var realms: [String]?
        public var options: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7Options?
        public var showAsButton: Bool?

        public init(
            id: String,
            name: String,
            authentication: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7Authentication? = nil,
            connectedAccounts: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7ConnectedAccounts? = nil,
            displayName: String? = nil,
            enabledClients: [String]? = nil,
            isDomainConnection: Bool? = nil,
            metadata: JSON? = nil,
            realms: [String]? = nil,
            options: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7Options? = nil,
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
            self.strategy = .waad
        }

        private init(
            id: String,
            name: String,
            strategy: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7.Strategy,
            authentication: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7Authentication?,
            connectedAccounts: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7ConnectedAccounts?,
            displayName: String?,
            enabledClients: [String]?,
            isDomainConnection: Bool?,
            metadata: JSON?,
            realms: [String]?,
            options: Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7Options?,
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

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7.Strategy {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventConnectionDeletedPreviousObject7 {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waad
    }
}
