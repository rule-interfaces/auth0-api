public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScimConfigurationResponseContent: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var connectionName: String
        public var strategy: String
        public var tenantName: String
        public var userIdAttribute: String
        public var mapping: [Auth0.ScimMappingItem]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            connectionId: String,
            connectionName: String,
            strategy: String,
            tenantName: String,
            userIdAttribute: String,
            mapping: [Auth0.ScimMappingItem],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.connectionId = connectionId
            self.connectionName = connectionName
            self.strategy = strategy
            self.tenantName = tenantName
            self.userIdAttribute = userIdAttribute
            self.mapping = mapping
            self.createdAt = createdAt
            self.updatedOn = updatedOn
        }
    }
}
