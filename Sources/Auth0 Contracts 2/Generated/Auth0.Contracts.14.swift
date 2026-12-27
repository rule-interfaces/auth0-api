public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Experimentation.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variations: Variations.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Auth0.Failure) -> Auth0.ListVariationsResponseContent
            func create(id: String, _ request: Auth0Contracts2.Experimentation.FeatureFlags.Variations.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateVariationResponseContent
            func get(id: String, vid: String) async throws(Auth0.Failure) -> Auth0.GetVariationResponseContent
            func update(id: String, vid: String, _ request: Auth0Contracts2.Experimentation.FeatureFlags.Variations.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateVariationResponseContent
            func delete(id: String, vid: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations: HTTP.Interface {}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experimentation/feature-flags"
        \.id
        "variations"
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experimentation/feature-flags"
        \.id
        "variations"
        HTTP.Body.json(Auth0Contracts2.Experimentation.FeatureFlags.Variations.Request.Create.self)
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experimentation/feature-flags"
        \.id
        "variations"
        \.vid
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experimentation/feature-flags"
        \.id
        "variations"
        \.vid
        HTTP.Body.json(Auth0Contracts2.Experimentation.FeatureFlags.Variations.Request.Update.self)
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experimentation/feature-flags"
        \.id
        "variations"
        \.vid
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations {
    public enum Request {}
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var overrides: [String: JSON]
        public var description: String?

        public init(name: String, overrides: [String: JSON], description: String? = nil) {
            self.name = name
            self.overrides = overrides
            self.description = description
        }
    }
}

extension Auth0Contracts2.Experimentation.FeatureFlags.Variations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var overrides: [String: JSON]?

        public init(name: String? = nil, description: String? = nil, overrides: [String: JSON]? = nil) {
            self.name = name
            self.description = description
            self.overrides = overrides
        }
    }
}
