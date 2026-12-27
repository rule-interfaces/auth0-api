public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSpringCM: Hashable, Sendable, JSON.Coded {
        public var acsurl: String?
        @Rest
        public var additional: [String: JSON]

        public init(acsurl: String? = nil, additional: [String: JSON] = [:]) {
            self.acsurl = acsurl
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonWAMS: Hashable, Sendable, JSON.Coded {
        public var masterkey: String?
        @Rest
        public var additional: [String: JSON]

        public init(masterkey: String? = nil, additional: [String: JSON] = [:]) {
            self.masterkey = masterkey
            self.additional = additional
        }
    }
}
