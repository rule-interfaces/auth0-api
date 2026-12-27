public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionSecretResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(name: String? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.updatedAt = updatedAt
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionError: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var msg: String?
        public var url: String?

        public init(id: String? = nil, msg: String? = nil, url: String? = nil) {
            self.id = id
            self.msg = msg
            self.url = url
        }
    }
}
