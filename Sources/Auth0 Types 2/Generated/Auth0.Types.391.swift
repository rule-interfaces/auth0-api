public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormWidgetGMapsAddressConfig: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var serverKey: String?

        public init(apiKey: String, serverKey: String? = nil) {
            self.apiKey = apiKey
            self.serverKey = serverKey
        }
    }
}
