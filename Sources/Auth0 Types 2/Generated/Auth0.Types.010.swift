public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeFonts: Hashable, Sendable, JSON.Coded {
        public var bodyText: Auth0.BrandingThemeFontBodyText
        public var buttonsText: Auth0.BrandingThemeFontButtonsText
        public var fontUrl: String
        public var inputLabels: Auth0.BrandingThemeFontInputLabels
        public var links: Auth0.BrandingThemeFontLinks
        public var linksStyle: Auth0.BrandingThemeFonts.LinksStyle
        public var referenceTextSize: Double
        public var subtitle: Auth0.BrandingThemeFontSubtitle
        public var title: Auth0.BrandingThemeFontTitle

        public init(
            bodyText: Auth0.BrandingThemeFontBodyText,
            buttonsText: Auth0.BrandingThemeFontButtonsText,
            fontUrl: String,
            inputLabels: Auth0.BrandingThemeFontInputLabels,
            links: Auth0.BrandingThemeFontLinks,
            linksStyle: Auth0.BrandingThemeFonts.LinksStyle,
            referenceTextSize: Double,
            subtitle: Auth0.BrandingThemeFontSubtitle,
            title: Auth0.BrandingThemeFontTitle
        ) {
            self.bodyText = bodyText
            self.buttonsText = buttonsText
            self.fontUrl = fontUrl
            self.inputLabels = inputLabels
            self.links = links
            self.linksStyle = linksStyle
            self.referenceTextSize = referenceTextSize
            self.subtitle = subtitle
            self.title = title
        }
    }
}

extension Auth0.BrandingThemeFonts.LinksStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "underlined": .underlined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .underlined: "underlined"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeFonts {
    public enum LinksStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case underlined
        case other(String)
    }
}
