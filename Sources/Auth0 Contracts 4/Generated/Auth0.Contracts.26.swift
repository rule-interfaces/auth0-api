public import Auth0_Types
public import Auth0_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserBlocks: UserBlocks.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Auth0Contracts4.UserBlocks.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.ListUserBlocksByIdentifierResponseContent
            func delete(_ query: Auth0Contracts4.UserBlocks.Request.DeleteQuery) async throws(Auth0.Failure)
            func list(id: String, _ query: Auth0Contracts4.UserBlocks.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListUserBlocksResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.UserBlocks: HTTP.Interface {}

extension Auth0Contracts4.UserBlocks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/user-blocks"
        HTTP.Query.form(Auth0Contracts4.UserBlocks.Request.GetQuery.self)
    }
}

extension Auth0Contracts4.UserBlocks.DeleteQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/user-blocks"
        HTTP.Query.form(Auth0Contracts4.UserBlocks.Request.DeleteQuery.self)
    }
}

extension Auth0Contracts4.UserBlocks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/user-blocks"
        \.id
        HTTP.Query.form(Auth0Contracts4.UserBlocks.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.UserBlocks.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/user-blocks"
        \.id
    }
}

extension Auth0Contracts4.UserBlocks {
    public enum Request {}
}

extension Auth0Contracts4.UserBlocks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var identifier: String
        public var considerBruteForceEnablement: Bool?

        public init(identifier: String, considerBruteForceEnablement: Bool? = nil) {
            self.identifier = identifier
            self.considerBruteForceEnablement = considerBruteForceEnablement
        }
    }
}

extension Auth0Contracts4.UserBlocks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}

extension Auth0Contracts4.UserBlocks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var considerBruteForceEnablement: Bool?

        public init(considerBruteForceEnablement: Bool? = nil) {
            self.considerBruteForceEnablement = considerBruteForceEnablement
        }
    }
}
