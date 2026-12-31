public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectoryProvisioningResponseContent: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var connectionName: String
        public var strategy: String
        public var mapping: [Auth0.DirectoryProvisioningMappingItem]
        public var synchronizeAutomatically: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var synchronizeGroups: Auth0.CreateDirectoryProvisioningResponseContent.SynchronizeGroups?
        public var lastSynchronizationAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastSynchronizationStatus: String?
        public var lastSynchronizationError: String?

        public init(
            connectionId: String,
            connectionName: String,
            strategy: String,
            mapping: [Auth0.DirectoryProvisioningMappingItem],
            synchronizeAutomatically: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            synchronizeGroups: Auth0.CreateDirectoryProvisioningResponseContent.SynchronizeGroups? = nil,
            lastSynchronizationAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSynchronizationStatus: String? = nil,
            lastSynchronizationError: String? = nil
        ) {
            self.connectionId = connectionId
            self.connectionName = connectionName
            self.strategy = strategy
            self.mapping = mapping
            self.synchronizeAutomatically = synchronizeAutomatically
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.synchronizeGroups = synchronizeGroups
            self.lastSynchronizationAt = lastSynchronizationAt
            self.lastSynchronizationStatus = lastSynchronizationStatus
            self.lastSynchronizationError = lastSynchronizationError
        }
    }
}

extension Auth0.CreateDirectoryProvisioningResponseContent.SynchronizeGroups {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "off": .off
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .off: "off"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateDirectoryProvisioningResponseContent {
    public enum SynchronizeGroups: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case off
        case selected
        case other(String)
    }
}
