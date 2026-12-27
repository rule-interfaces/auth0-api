public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeColors: Hashable, Sendable, JSON.Coded {
        public var bodyText: String
        public var error: String
        public var header: String
        public var icons: String
        public var inputBackground: String
        public var inputBorder: String
        public var inputFilledText: String
        public var inputLabelsPlaceholders: String
        public var linksFocusedComponents: String
        public var primaryButton: String
        public var primaryButtonLabel: String
        public var secondaryButtonBorder: String
        public var secondaryButtonLabel: String
        public var success: String
        public var widgetBackground: String
        public var widgetBorder: String
        public var baseFocusColor: String?
        public var baseHoverColor: String?
        public var captchaWidgetTheme: Auth0.BrandingThemeColors.CaptchaWidgetTheme?
        public var readOnlyBackground: String?

        public init(
            bodyText: String,
            error: String,
            header: String,
            icons: String,
            inputBackground: String,
            inputBorder: String,
            inputFilledText: String,
            inputLabelsPlaceholders: String,
            linksFocusedComponents: String,
            primaryButton: String,
            primaryButtonLabel: String,
            secondaryButtonBorder: String,
            secondaryButtonLabel: String,
            success: String,
            widgetBackground: String,
            widgetBorder: String,
            baseFocusColor: String? = nil,
            baseHoverColor: String? = nil,
            captchaWidgetTheme: Auth0.BrandingThemeColors.CaptchaWidgetTheme? = nil,
            readOnlyBackground: String? = nil
        ) {
            self.bodyText = bodyText
            self.error = error
            self.header = header
            self.icons = icons
            self.inputBackground = inputBackground
            self.inputBorder = inputBorder
            self.inputFilledText = inputFilledText
            self.inputLabelsPlaceholders = inputLabelsPlaceholders
            self.linksFocusedComponents = linksFocusedComponents
            self.primaryButton = primaryButton
            self.primaryButtonLabel = primaryButtonLabel
            self.secondaryButtonBorder = secondaryButtonBorder
            self.secondaryButtonLabel = secondaryButtonLabel
            self.success = success
            self.widgetBackground = widgetBackground
            self.widgetBorder = widgetBorder
            self.baseFocusColor = baseFocusColor
            self.baseHoverColor = baseHoverColor
            self.captchaWidgetTheme = captchaWidgetTheme
            self.readOnlyBackground = readOnlyBackground
        }
    }
}

extension Auth0.BrandingThemeColors.CaptchaWidgetTheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeColors {
    public enum CaptchaWidgetTheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case dark
        case light
        case other(String)
    }
}
