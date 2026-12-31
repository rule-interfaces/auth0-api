public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormStyle: Hashable, Sendable, JSON.Coded {
        public var css: String?

        public init(css: String? = nil) {
            self.css = css
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGroupResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var tenantName: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalId: String?
        public var connectionId: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            name: String,
            tenantName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String? = nil,
            connectionId: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.tenantName = tenantName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.connectionId = connectionId
            self.additional = additional
        }
    }
}
