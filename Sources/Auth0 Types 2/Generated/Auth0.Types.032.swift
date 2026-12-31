public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFlowsVaultConnectionResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var appId: String
        public var name: String
        public var ready: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fingerprint: String
        public var environment: String?
        public var accountName: String?
        public var refreshedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            appId: String,
            name: String,
            ready: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fingerprint: String,
            environment: String? = nil,
            accountName: String? = nil,
            refreshedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.appId = appId
            self.name = name
            self.ready = ready
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.fingerprint = fingerprint
            self.environment = environment
            self.accountName = accountName
            self.refreshedAt = refreshedAt
        }
    }
}
