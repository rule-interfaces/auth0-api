public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddonSSOIntegration: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var version: String?
        @Rest
        public var additional: [String: JSON]

        public init(name: String? = nil, version: String? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.version = version
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientMobileAndroid: Hashable, Sendable, JSON.Coded {
        public var appPackageName: String?
        public var sha256CertFingerprints: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(appPackageName: String? = nil, sha256CertFingerprints: [String]? = nil, additional: [String: JSON] = [:]) {
            self.appPackageName = appPackageName
            self.sha256CertFingerprints = sha256CertFingerprints
            self.additional = additional
        }
    }
}
