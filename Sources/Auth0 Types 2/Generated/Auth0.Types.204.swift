public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGroupsResponseSchema: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var externalId: String?
        public var connectionId: String?
        public var tenantName: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var membershipCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            name: String? = nil,
            externalId: String? = nil,
            connectionId: String? = nil,
            tenantName: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            membershipCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.externalId = externalId
            self.connectionId = connectionId
            self.tenantName = tenantName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.membershipCreatedAt = membershipCreatedAt
            self.additional = additional
        }
    }
}
