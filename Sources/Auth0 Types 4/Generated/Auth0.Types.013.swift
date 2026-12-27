public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneTemplateContent: Hashable, Sendable, JSON.Coded {
        public var syntax: String?
        public var from: String?
        public var body: Auth0.PhoneTemplateBody?

        public init(syntax: String? = nil, from: String? = nil, body: Auth0.PhoneTemplateBody? = nil) {
            self.syntax = syntax
            self.from = from
            self.body = body
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialPhoneTemplateContent: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var body: Auth0.PhoneTemplateBody?

        public init(from: String? = nil, body: Auth0.PhoneTemplateBody? = nil) {
            self.from = from
            self.body = body
        }
    }
}
