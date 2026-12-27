public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientMobile: Hashable, Sendable, JSON.Coded {
        public var android: Auth0.ClientMobileAndroid?
        public var ios: Auth0.ClientMobileiOS?
        @Rest
        public var additional: [String: JSON]

        public init(android: Auth0.ClientMobileAndroid? = nil, ios: Auth0.ClientMobileiOS? = nil, additional: [String: JSON] = [:]) {
            self.android = android
            self.ios = ios
            self.additional = additional
        }
    }
}
