public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeIdentifiers: Hashable, Sendable, JSON.Coded {
        public var loginDisplay: Auth0.BrandingThemeIdentifiers.LoginDisplay
        public var otpAutocomplete: Bool
        public var phoneDisplay: Auth0.BrandingThemeIdentifiersPhoneDisplay

        public init(loginDisplay: Auth0.BrandingThemeIdentifiers.LoginDisplay, otpAutocomplete: Bool, phoneDisplay: Auth0.BrandingThemeIdentifiersPhoneDisplay) {
            self.loginDisplay = loginDisplay
            self.otpAutocomplete = otpAutocomplete
            self.phoneDisplay = phoneDisplay
        }
    }
}

extension Auth0.BrandingThemeIdentifiers.LoginDisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "separate": .separate
            case "unified": .unified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .separate: "separate"
        case .unified: "unified"
        case .other(let value): value
        }
    }
}

extension Auth0.BrandingThemeIdentifiers {
    public enum LoginDisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case separate
        case unified
        case other(String)
    }
}
