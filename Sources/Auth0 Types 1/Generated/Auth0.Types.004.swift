public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionModuleDependencyRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var version: String

        public init(name: String, version: String) {
            self.name = name
            self.version = version
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResponseContent: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: JSON
        public var externalAgentId: String?

        public init(
            agentId: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: JSON,
            externalAgentId: String? = nil
        ) {
            self.agentId = agentId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.externalAgentId = externalAgentId
        }
    }
}
