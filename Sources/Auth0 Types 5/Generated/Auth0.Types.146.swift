public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamWebhookConfiguration: Hashable, Sendable, JSON.Coded {
        public var webhookEndpoint: String
        public var webhookAuthorization: Auth0.EventStreamWebhookAuthorizationResponse

        public init(webhookEndpoint: String, webhookAuthorization: Auth0.EventStreamWebhookAuthorizationResponse) {
            self.webhookEndpoint = webhookEndpoint
            self.webhookAuthorization = webhookAuthorization
        }
    }
}
