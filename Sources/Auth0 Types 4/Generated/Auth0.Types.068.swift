public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRateLimitPolicyResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let resource: Auth0.UpdateRateLimitPolicyResponseContent.Resource
        public let consumer: Auth0.UpdateRateLimitPolicyResponseContent.Consumer
        public var consumerSelector: String
        public var configuration: Auth0.RateLimitPolicyConfiguration
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            consumerSelector: String,
            configuration: Auth0.RateLimitPolicyConfiguration,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.consumerSelector = consumerSelector
            self.configuration = configuration
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.resource = .oauthAuthenticationApi
            self.consumer = .client
        }

        private init(
            id: String,
            resource: Auth0.UpdateRateLimitPolicyResponseContent.Resource,
            consumer: Auth0.UpdateRateLimitPolicyResponseContent.Consumer,
            consumerSelector: String,
            configuration: Auth0.RateLimitPolicyConfiguration,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.resource = resource
            self.consumer = consumer
            self.consumerSelector = consumerSelector
            self.configuration = configuration
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Auth0.UpdateRateLimitPolicyResponseContent.Resource {
    public var description: String { rawValue }
}

extension Auth0.UpdateRateLimitPolicyResponseContent.Consumer {
    public var description: String { rawValue }
}

extension Auth0.UpdateRateLimitPolicyResponseContent {
    public enum Resource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthAuthenticationApi = "oauth_authentication_api"
    }
}

extension Auth0.UpdateRateLimitPolicyResponseContent {
    public enum Consumer: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}
