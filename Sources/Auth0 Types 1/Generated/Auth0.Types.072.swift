public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeIdentifiersPhoneDisplay: Hashable, Sendable, JSON.Coded {
        public var formatting: Auth0.BrandingThemeIdentifiersPhoneDisplay.Formatting
        public var masking: Auth0.BrandingThemeIdentifiersPhoneDisplay.Masking

        public init(formatting: Auth0.BrandingThemeIdentifiersPhoneDisplay.Formatting, masking: Auth0.BrandingThemeIdentifiersPhoneDisplay.Masking) {
            self.formatting = formatting
            self.masking = masking
        }
    }
}

extension Auth0.BrandingThemeIdentifiersPhoneDisplay.Formatting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "international": .international
            case "regional": .regional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .international: "international"
        case .regional: "regional"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeIdentifiersPhoneDisplay.Masking {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hide_country_code": .hideCountryCode
            case "mask_digits": .maskDigits
            case "show_all": .showAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hideCountryCode: "hide_country_code"
        case .maskDigits: "mask_digits"
        case .showAll: "show_all"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeIdentifiersPhoneDisplay {
    public enum Formatting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case international
        case regional
        case other(String)
    }
}

extension Auth0.BrandingThemeIdentifiersPhoneDisplay {
    public enum Masking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hideCountryCode
        case maskDigits
        case showAll
        case other(String)
    }
}
