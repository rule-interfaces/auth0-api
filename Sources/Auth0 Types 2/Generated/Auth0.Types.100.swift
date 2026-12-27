public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTokenExchangeProfileResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var subjectTokenType: String?
        public var actionId: String?
        public var type: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            name: String? = nil,
            subjectTokenType: String? = nil,
            actionId: String? = nil,
            type: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.subjectTokenType = subjectTokenType
            self.actionId = actionId
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.additional = additional
        }
    }
}
