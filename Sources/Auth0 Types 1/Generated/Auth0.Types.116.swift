public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var connection: String
        public var connectionId: String
        public var strategy: String
        public let accessType: Auth0.ConnectedAccount.AccessType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var scopes: [String]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var organizationId: String?

        public init(
            id: String,
            connection: String,
            connectionId: String,
            strategy: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            scopes: [String]? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            organizationId: String? = nil
        ) {
            self.id = id
            self.connection = connection
            self.connectionId = connectionId
            self.strategy = strategy
            self.createdAt = createdAt
            self.scopes = scopes
            self.expiresAt = expiresAt
            self.organizationId = organizationId
            self.accessType = .offline
        }

        private init(
            id: String,
            connection: String,
            connectionId: String,
            strategy: String,
            accessType: Auth0.ConnectedAccount.AccessType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            scopes: [String]?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            organizationId: String?
        ) {
            self.id = id
            self.connection = connection
            self.connectionId = connectionId
            self.strategy = strategy
            self.accessType = accessType
            self.createdAt = createdAt
            self.scopes = scopes
            self.expiresAt = expiresAt
            self.organizationId = organizationId
        }
    }
}

extension Auth0.ConnectedAccount.AccessType {
    public var description: String { rawValue }
}

extension Auth0.ConnectedAccount {
    public enum AccessType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case offline
    }
}
