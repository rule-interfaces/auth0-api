public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAculResponseContent: Hashable, Sendable, JSON.Coded {
        public var renderingMode: Auth0.UpdateAculResponseContent.RenderingMode?
        public var contextConfiguration: [Auth0.AculContextConfigurationItem]?
        public var defaultHeadTagsDisabled: Bool?
        public var usePageTemplate: Bool?
        public var headTags: [Auth0.AculHeadTag]?
        public var filters: Auth0.AculFilters?
        @Rest
        public var additional: [String: JSON]

        public init(
            renderingMode: Auth0.UpdateAculResponseContent.RenderingMode? = nil,
            contextConfiguration: [Auth0.AculContextConfigurationItem]? = nil,
            defaultHeadTagsDisabled: Bool? = nil,
            usePageTemplate: Bool? = nil,
            headTags: [Auth0.AculHeadTag]? = nil,
            filters: Auth0.AculFilters? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.renderingMode = renderingMode
            self.contextConfiguration = contextConfiguration
            self.defaultHeadTagsDisabled = defaultHeadTagsDisabled
            self.usePageTemplate = usePageTemplate
            self.headTags = headTags
            self.filters = filters
            self.additional = additional
        }
    }
}

extension Auth0.UpdateAculResponseContent.RenderingMode {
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

extension Auth0.UpdateAculResponseContent {
    public enum RenderingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advanced
        case standard
        case other(String)
    }
}
