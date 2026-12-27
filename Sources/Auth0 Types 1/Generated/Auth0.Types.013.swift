public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeWidget: Hashable, Sendable, JSON.Coded {
        public var headerTextAlignment: Auth0.BrandingThemeWidget.HeaderTextAlignment
        public var logoHeight: Double
        public var logoPosition: Auth0.BrandingThemeWidget.LogoPosition
        public var logoUrl: String
        public var socialButtonsLayout: Auth0.BrandingThemeWidget.SocialButtonsLayout

        public init(
            headerTextAlignment: Auth0.BrandingThemeWidget.HeaderTextAlignment,
            logoHeight: Double,
            logoPosition: Auth0.BrandingThemeWidget.LogoPosition,
            logoUrl: String,
            socialButtonsLayout: Auth0.BrandingThemeWidget.SocialButtonsLayout
        ) {
            self.headerTextAlignment = headerTextAlignment
            self.logoHeight = logoHeight
            self.logoPosition = logoPosition
            self.logoUrl = logoUrl
            self.socialButtonsLayout = socialButtonsLayout
        }
    }
}

extension Auth0.BrandingThemeWidget.HeaderTextAlignment {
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

extension Auth0.BrandingThemeWidget.LogoPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "left": .left
            case "none": .none
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .left: "left"
        case .none: "none"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeWidget.SocialButtonsLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bottom": .bottom
            case "top": .top
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bottom: "bottom"
        case .top: "top"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeWidget {
    public enum HeaderTextAlignment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Auth0.BrandingThemeWidget {
    public enum LogoPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case none
        case right
        case other(String)
    }
}

extension Auth0.BrandingThemeWidget {
    public enum SocialButtonsLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bottom
        case top
        case other(String)
    }
}
