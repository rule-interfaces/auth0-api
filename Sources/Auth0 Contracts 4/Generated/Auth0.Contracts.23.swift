public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TokenExchangeProfiles: TokenExchangeProfiles.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts4.TokenExchangeProfiles.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListTokenExchangeProfileResponseContent
            func create(_ request: Auth0Contracts4.TokenExchangeProfiles.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateTokenExchangeProfileResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetTokenExchangeProfileResponseContent
            func update(id: String, _ request: Auth0Contracts4.TokenExchangeProfiles.Request.Update) async throws(Auth0.Failure)
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.TokenExchangeProfiles: HTTP.Interface {}

extension Auth0Contracts4.TokenExchangeProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/token-exchange-profiles"
        HTTP.Query.form(Auth0Contracts4.TokenExchangeProfiles.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.TokenExchangeProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/token-exchange-profiles"
        HTTP.Body.json(Auth0Contracts4.TokenExchangeProfiles.Request.Create.self)
    }
}

extension Auth0Contracts4.TokenExchangeProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/token-exchange-profiles"
        \.id
    }
}

extension Auth0Contracts4.TokenExchangeProfiles.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/token-exchange-profiles"
        \.id
        HTTP.Body.json(Auth0Contracts4.TokenExchangeProfiles.Request.Update.self)
    }
}

extension Auth0Contracts4.TokenExchangeProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/token-exchange-profiles"
        \.id
    }
}

extension Auth0Contracts4.TokenExchangeProfiles {
    public enum Request {}
}

extension Auth0Contracts4.TokenExchangeProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?

        public init(from: String? = nil, take: Int64? = nil) {
            self.from = from
            self.take = take
        }
    }
}

extension Auth0Contracts4.TokenExchangeProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var subjectTokenType: String
        public var actionId: String
        public let type: Auth0Contracts4.TokenExchangeProfiles.Request.Create.TypeValue

        public init(name: String, subjectTokenType: String, actionId: String) {
            self.name = name
            self.subjectTokenType = subjectTokenType
            self.actionId = actionId
            self.type = .customAuthentication
        }

        private init(name: String, subjectTokenType: String, actionId: String, type: Auth0Contracts4.TokenExchangeProfiles.Request.Create.TypeValue) {
            self.name = name
            self.subjectTokenType = subjectTokenType
            self.actionId = actionId
            self.type = type
        }
    }
}

extension Auth0Contracts4.TokenExchangeProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var subjectTokenType: String?

        public init(name: String? = nil, subjectTokenType: String? = nil) {
            self.name = name
            self.subjectTokenType = subjectTokenType
        }
    }
}

extension Auth0Contracts4.TokenExchangeProfiles.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension Auth0Contracts4.TokenExchangeProfiles.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customAuthentication = "custom_authentication"
    }
}
