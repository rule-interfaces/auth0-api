public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioProviderCredentials: Hashable, Sendable, JSON.Coded {
        public var authToken: String

        public init(authToken: String) {
            self.authToken = authToken
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneTemplateBody: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var voice: String?

        public init(text: String? = nil, voice: String? = nil) {
            self.text = text
            self.voice = voice
        }
    }
}
