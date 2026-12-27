public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_5
public import Auth0_Types_6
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

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forms: Forms.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts2.Forms.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListFormsResponseContent
            func create(_ request: Auth0Contracts2.Forms.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateFormResponseContent
            func get(id: String, _ query: Auth0Contracts2.Forms.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetFormResponseContent
            func update(id: String, _ request: Auth0Contracts2.Forms.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateFormResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Forms: HTTP.Interface {}

extension Auth0Contracts2.Forms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/forms"
        HTTP.Query.form(Auth0Contracts2.Forms.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Forms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/forms"
        HTTP.Body.json(Auth0Contracts2.Forms.Request.Create.self)
    }
}

extension Auth0Contracts2.Forms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/forms"
        \.id
        HTTP.Query.form(Auth0Contracts2.Forms.Request.GetQuery.self)
    }
}

extension Auth0Contracts2.Forms.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/forms"
        \.id
        HTTP.Body.json(Auth0Contracts2.Forms.Request.Update.self)
    }
}

extension Auth0Contracts2.Forms.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/forms"
        \.id
    }
}

extension Auth0Contracts2.Forms {
    public enum Request {}
}

extension Auth0Contracts2.Forms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var hydrate: [Auth0Contracts2.Forms.Request.ListQuery.Hydrate]?

        public init(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil, hydrate: [Auth0Contracts2.Forms.Request.ListQuery.Hydrate]? = nil) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.hydrate = hydrate
        }
    }
}

extension Auth0Contracts2.Forms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var messages: Auth0.FormMessages?
        public var languages: Auth0.FormLanguages?
        public var translations: [String: JSON]?
        public var nodes: [Auth0.FormNode]?
        public var start: Auth0.FormStartNode?
        public var ending: Auth0.FormEndingNode?
        public var style: Auth0.FormStyle?

        public init(
            name: String,
            messages: Auth0.FormMessages? = nil,
            languages: Auth0.FormLanguages? = nil,
            translations: [String: JSON]? = nil,
            nodes: [Auth0.FormNode]? = nil,
            start: Auth0.FormStartNode? = nil,
            ending: Auth0.FormEndingNode? = nil,
            style: Auth0.FormStyle? = nil
        ) {
            self.name = name
            self.messages = messages
            self.languages = languages
            self.translations = translations
            self.nodes = nodes
            self.start = start
            self.ending = ending
            self.style = style
        }
    }
}

extension Auth0Contracts2.Forms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var hydrate: [Auth0Contracts2.Forms.Request.GetQuery.Hydrate]?

        public init(hydrate: [Auth0Contracts2.Forms.Request.GetQuery.Hydrate]? = nil) {
            self.hydrate = hydrate
        }
    }
}

extension Auth0Contracts2.Forms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var messages: Auth0.FormMessages?
        public var languages: Auth0.FormLanguages?
        public var translations: [String: JSON]?
        public var nodes: [Auth0.FormNode]?
        public var start: Auth0.FormStartNode?
        public var ending: Auth0.FormEndingNode?
        public var style: Auth0.FormStyle?

        public init(
            name: String? = nil,
            messages: Auth0.FormMessages? = nil,
            languages: Auth0.FormLanguages? = nil,
            translations: [String: JSON]? = nil,
            nodes: [Auth0.FormNode]? = nil,
            start: Auth0.FormStartNode? = nil,
            ending: Auth0.FormEndingNode? = nil,
            style: Auth0.FormStyle? = nil
        ) {
            self.name = name
            self.messages = messages
            self.languages = languages
            self.translations = translations
            self.nodes = nodes
            self.start = start
            self.ending = ending
            self.style = style
        }
    }
}

extension Auth0Contracts2.Forms.Request.ListQuery.Hydrate {
    public var description: String { rawValue }
}

extension Auth0Contracts2.Forms.Request.ListQuery {
    public enum Hydrate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flowCount = "flow_count"
        case links
    }
}

extension Auth0Contracts2.Forms.Request.GetQuery.Hydrate {
    public var description: String { rawValue }
}

extension Auth0Contracts2.Forms.Request.GetQuery {
    public enum Hydrate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flowCount = "flow_count"
        case links
    }
}
