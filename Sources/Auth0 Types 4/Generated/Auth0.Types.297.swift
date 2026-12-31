public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldPaymentConfigChargeOneOffOneOff: Hashable, Sendable, JSON.Coded {
        public var amount: Auth0.FormFieldPaymentConfigChargeOneOffOneOffAmount
        public var currency: Auth0.FormFieldPaymentConfigChargeOneOffOneOff.Currency
        @Rest
        public var additional: [String: JSON]

        public init(amount: Auth0.FormFieldPaymentConfigChargeOneOffOneOffAmount, currency: Auth0.FormFieldPaymentConfigChargeOneOffOneOff.Currency, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currency = currency
            self.additional = additional
        }
    }
}

extension Auth0.FormFieldPaymentConfigChargeOneOffOneOff.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUD": .aud
            case "CAD": .cad
            case "CHF": .chf
            case "EUR": .eur
            case "GBP": .gbp
            case "INR": .inr
            case "MXN": .mxn
            case "SEK": .sek
            case "USD": .usd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aud: "AUD"
        case .cad: "CAD"
        case .chf: "CHF"
        case .eur: "EUR"
        case .gbp: "GBP"
        case .inr: "INR"
        case .mxn: "MXN"
        case .sek: "SEK"
        case .usd: "USD"
        case .other(let value): value
        }
    }
}

extension Auth0.FormFieldPaymentConfigChargeOneOffOneOff {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aud
        case cad
        case chf
        case eur
        case gbp
        case inr
        case mxn
        case sek
        case usd
        case other(String)
    }
}
