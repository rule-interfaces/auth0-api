public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemePageBackground: Hashable, Sendable, JSON.Coded {
        public var backgroundColor: String
        public var backgroundImageUrl: String
        public var pageLayout: Auth0.BrandingThemePageBackground.PageLayout

        public init(backgroundColor: String, backgroundImageUrl: String, pageLayout: Auth0.BrandingThemePageBackground.PageLayout) {
            self.backgroundColor = backgroundColor
            self.backgroundImageUrl = backgroundImageUrl
            self.pageLayout = pageLayout
        }
    }
}

extension Auth0.BrandingThemePageBackground.PageLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "left": .left
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .left: "left"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemePageBackground {
    public enum PageLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}
