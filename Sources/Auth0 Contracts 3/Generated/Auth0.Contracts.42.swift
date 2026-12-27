public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3.Prompts.Screen {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rendering: Rendering.Interface, Sendable {
        public protocol Interface {
            func get(prompt: String, screen: String) async throws(Auth0.Failure) -> Auth0.GetAculResponseContent
            func update(prompt: String, screen: String, _ request: Auth0Contracts3.Prompts.Screen.Rendering.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateAculResponseContent
        }
    }
}

extension Auth0Contracts3.Prompts.Screen.Rendering: HTTP.Interface {}

extension Auth0Contracts3.Prompts.Screen.Rendering.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/prompts"
        \.prompt
        "screen"
        \.screen
        "rendering"
    }
}

extension Auth0Contracts3.Prompts.Screen.Rendering.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/prompts"
        \.prompt
        "screen"
        \.screen
        "rendering"
        HTTP.Body.json(Auth0Contracts3.Prompts.Screen.Rendering.Request.Update.self)
    }
}

extension Auth0Contracts3.Prompts.Screen.Rendering {
    public enum Request {}
}

extension Auth0Contracts3.Prompts.Screen.Rendering.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var renderingMode: Auth0Contracts3.Prompts.Screen.Rendering.Request.Update.RenderingMode?
        public var contextConfiguration: [Auth0.AculContextConfigurationItem]?
        public var defaultHeadTagsDisabled: Bool?
        public var usePageTemplate: Bool?
        public var headTags: [Auth0.AculHeadTag]?
        public var filters: Auth0.AculFilters?

        public init(
            renderingMode: Auth0Contracts3.Prompts.Screen.Rendering.Request.Update.RenderingMode? = nil,
            contextConfiguration: [Auth0.AculContextConfigurationItem]? = nil,
            defaultHeadTagsDisabled: Bool? = nil,
            usePageTemplate: Bool? = nil,
            headTags: [Auth0.AculHeadTag]? = nil,
            filters: Auth0.AculFilters? = nil
        ) {
            self.renderingMode = renderingMode
            self.contextConfiguration = contextConfiguration
            self.defaultHeadTagsDisabled = defaultHeadTagsDisabled
            self.usePageTemplate = usePageTemplate
            self.headTags = headTags
            self.filters = filters
        }
    }
}

extension Auth0Contracts3.Prompts.Screen.Rendering.Request.Update.RenderingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "advanced": .advanced
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advanced: "advanced"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Prompts.Screen.Rendering.Request.Update {
    public enum RenderingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advanced
        case standard
        case other(String)
    }
}
