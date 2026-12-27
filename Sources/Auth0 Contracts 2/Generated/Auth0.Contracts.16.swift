public import Auth0_Types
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

extension Auth0Contracts2.Experimentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts2.Experimentation.Segments.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListSegmentsResponseContent
            func create(_ request: Auth0Contracts2.Experimentation.Segments.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateSegmentResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetSegmentResponseContent
            func update(id: String, _ request: Auth0Contracts2.Experimentation.Segments.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateSegmentResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Experimentation.Segments: HTTP.Interface {}

extension Auth0Contracts2.Experimentation.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experimentation/segments"
        HTTP.Query.form(Auth0Contracts2.Experimentation.Segments.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Experimentation.Segments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experimentation/segments"
        HTTP.Body.json(Auth0Contracts2.Experimentation.Segments.Request.Create.self)
    }
}

extension Auth0Contracts2.Experimentation.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experimentation/segments"
        \.id
    }
}

extension Auth0Contracts2.Experimentation.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experimentation/segments"
        \.id
        HTTP.Body.json(Auth0Contracts2.Experimentation.Segments.Request.Update.self)
    }
}

extension Auth0Contracts2.Experimentation.Segments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experimentation/segments"
        \.id
    }
}

extension Auth0Contracts2.Experimentation.Segments {
    public enum Request {}
}

extension Auth0Contracts2.Experimentation.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?
        public var type: Auth0Contracts2.Experimentation.Segments.Request.ListQuery.TypeValue?

        public init(from: String? = nil, take: Int64? = nil, type: Auth0Contracts2.Experimentation.Segments.Request.ListQuery.TypeValue? = nil) {
            self.from = from
            self.take = take
            self.type = type
        }
    }
}

extension Auth0Contracts2.Experimentation.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var rules: [Auth0.SegmentRule]
        public var description: String?

        public init(name: String, rules: [Auth0.SegmentRule], description: String? = nil) {
            self.name = name
            self.rules = rules
            self.description = description
        }
    }
}

extension Auth0Contracts2.Experimentation.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var rules: [Auth0.SegmentRule]?
        public var status: Auth0Contracts2.Experimentation.Segments.Request.Update.Status?

        public init(name: String? = nil, description: String? = nil, rules: [Auth0.SegmentRule]? = nil, status: Auth0Contracts2.Experimentation.Segments.Request.Update.Status? = nil) {
            self.name = name
            self.description = description
            self.rules = rules
            self.status = status
        }
    }
}

extension Auth0Contracts2.Experimentation.Segments.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension Auth0Contracts2.Experimentation.Segments.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auth0
        case `self`
    }
}

extension Auth0Contracts2.Experimentation.Segments.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Experimentation.Segments.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}
