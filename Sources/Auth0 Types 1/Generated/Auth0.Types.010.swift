public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeBorders: Hashable, Sendable, JSON.Coded {
        public var buttonBorderRadius: Double
        public var buttonBorderWeight: Double
        public var buttonsStyle: Auth0.BrandingThemeBorders.ButtonsStyle
        public var inputBorderRadius: Double
        public var inputBorderWeight: Double
        public var inputsStyle: Auth0.BrandingThemeBorders.InputsStyle
        public var showWidgetShadow: Bool
        public var widgetBorderWeight: Double
        public var widgetCornerRadius: Double

        public init(
            buttonBorderRadius: Double,
            buttonBorderWeight: Double,
            buttonsStyle: Auth0.BrandingThemeBorders.ButtonsStyle,
            inputBorderRadius: Double,
            inputBorderWeight: Double,
            inputsStyle: Auth0.BrandingThemeBorders.InputsStyle,
            showWidgetShadow: Bool,
            widgetBorderWeight: Double,
            widgetCornerRadius: Double
        ) {
            self.buttonBorderRadius = buttonBorderRadius
            self.buttonBorderWeight = buttonBorderWeight
            self.buttonsStyle = buttonsStyle
            self.inputBorderRadius = inputBorderRadius
            self.inputBorderWeight = inputBorderWeight
            self.inputsStyle = inputsStyle
            self.showWidgetShadow = showWidgetShadow
            self.widgetBorderWeight = widgetBorderWeight
            self.widgetCornerRadius = widgetCornerRadius
        }
    }
}

extension Auth0.BrandingThemeBorders.ButtonsStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pill": .pill
            case "rounded": .rounded
            case "sharp": .sharp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pill: "pill"
        case .rounded: "rounded"
        case .sharp: "sharp"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeBorders.InputsStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pill": .pill
            case "rounded": .rounded
            case "sharp": .sharp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pill: "pill"
        case .rounded: "rounded"
        case .sharp: "sharp"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeBorders {
    public enum ButtonsStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pill
        case rounded
        case sharp
        case other(String)
    }
}

extension Auth0.BrandingThemeBorders {
    public enum InputsStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pill
        case rounded
        case sharp
        case other(String)
    }
}
