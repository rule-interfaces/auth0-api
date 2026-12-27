public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionCustomScripts: Hashable, Sendable, JSON.Coded {
        public var login: String?
        public var getUser: String?
        public var delete: String?
        public var changePassword: String?
        public var verify: String?
        public var create: String?
        public var changeUsername: String?
        public var changeEmail: String?
        public var changePhoneNumber: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            login: String? = nil,
            getUser: String? = nil,
            delete: String? = nil,
            changePassword: String? = nil,
            verify: String? = nil,
            create: String? = nil,
            changeUsername: String? = nil,
            changeEmail: String? = nil,
            changePhoneNumber: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.login = login
            self.getUser = getUser
            self.delete = delete
            self.changePassword = changePassword
            self.verify = verify
            self.create = create
            self.changeUsername = changeUsername
            self.changeEmail = changeEmail
            self.changePhoneNumber = changePhoneNumber
            self.additional = additional
        }
    }
}
