public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_5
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
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            var variations: Auth0Contracts2.Experimentation.FeatureFlags.Variations { get }
            func list(_ query: Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListFeatureFlagsResponseContent
            func create(_ request: Auth0Contracts2.Experimentation.FeatureFlags.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateFeatureFlagResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetFeatureFlagResponseContent
            func update(id: String, _ request: Auth0Contracts2.Experimentation.FeatureFlags.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateFeatureFlagResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags: HTTP.Interface {}

extension Auth0Contracts2.Experimentation.FeatureFlags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experimentation/feature-flags"
        HTTP.Query.form(Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experimentation/feature-flags"
        HTTP.Body.json(Auth0Contracts2.Experimentation.FeatureFlags.Request.Create.self)
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experimentation/feature-flags"
        \.id
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experimentation/feature-flags"
        \.id
        HTTP.Body.json(Auth0Contracts2.Experimentation.FeatureFlags.Request.Update.self)
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experimentation/feature-flags"
        \.id
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags {
    public enum Request {}
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?
        public var type: Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.TypeValue?
        public var status: Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.Status?

        public init(
            from: String? = nil,
            take: Int64? = nil,
            type: Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.TypeValue? = nil,
            status: Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.Status? = nil
        ) {
            self.from = from
            self.take = take
            self.type = type
            self.status = status
        }
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parameters: [String: Auth0.FeatureFlagConfigParam]
        public var description: String?

        public init(name: String, parameters: [String: Auth0.FeatureFlagConfigParam], description: String? = nil) {
            self.name = name
            self.parameters = parameters
            self.description = description
        }
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var parameters: [String: Auth0.FeatureFlagConfigParam]?
        public var status: Auth0Contracts2.Experimentation.FeatureFlags.Request.Update.Status?

        public init(
            name: String? = nil,
            description: String? = nil,
            parameters: [String: Auth0.FeatureFlagConfigParam]? = nil,
            status: Auth0Contracts2.Experimentation.FeatureFlags.Request.Update.Status? = nil
        ) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.status = status
        }
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auth0
        case `self`
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case active
        case archived
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case archived
        case other(String)
    }
}
