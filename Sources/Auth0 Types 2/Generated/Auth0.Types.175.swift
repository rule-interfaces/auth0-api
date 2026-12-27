public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleGroup: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var externalId: String?
        public var connectionId: String?
        public var organizationId: String?
        public var tenantName: String?
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            name: String,
            externalId: String? = nil,
            connectionId: String? = nil,
            organizationId: String? = nil,
            tenantName: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.externalId = externalId
            self.connectionId = connectionId
            self.organizationId = organizationId
            self.tenantName = tenantName
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
