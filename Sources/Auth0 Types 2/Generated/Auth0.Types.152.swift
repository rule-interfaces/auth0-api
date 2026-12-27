public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormEndingNodeAfterSubmit: Hashable, Sendable, JSON.Coded {
        public var flowId: String?

        public init(flowId: String? = nil) {
            self.flowId = flowId
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGrant: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("clientID")
        public var clientId: String?
        public var userId: String?
        public var audience: String?
        public var scope: [String]?
        public var organizationId: String?

        public init(id: String? = nil, clientId: String? = nil, userId: String? = nil, audience: String? = nil, scope: [String]? = nil, organizationId: String? = nil) {
            self.id = id
            self.clientId = clientId
            self.userId = userId
            self.audience = audience
            self.scope = scope
            self.organizationId = organizationId
        }
    }
}
