public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonRMS: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Rest
        public var additional: [String: JSON]

        public init(url: String, additional: [String: JSON] = [:]) {
            self.url = url
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonMSCRM: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Rest
        public var additional: [String: JSON]

        public init(url: String, additional: [String: JSON] = [:]) {
            self.url = url
            self.additional = additional
        }
    }
}
