public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormWidgetAuth0VerifiableCredentialsConfig: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var alternateText: String
        public var accessToken: String
        public var verificationId: String
        public var size: Double?
        public var maxWait: Double?

        public init(url: String, alternateText: String, accessToken: String, verificationId: String, size: Double? = nil, maxWait: Double? = nil) {
            self.url = url
            self.alternateText = alternateText
            self.accessToken = accessToken
            self.verificationId = verificationId
            self.size = size
            self.maxWait = maxWait
        }
    }
}
