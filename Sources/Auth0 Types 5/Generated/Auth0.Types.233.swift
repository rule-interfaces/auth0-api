public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldPaymentConfigChargeOneOff: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FormFieldPaymentConfigChargeOneOff.TypeValue
        public var oneOff: Auth0.FormFieldPaymentConfigChargeOneOffOneOff

        public init(oneOff: Auth0.FormFieldPaymentConfigChargeOneOffOneOff) {
            self.oneOff = oneOff
            self.type = .oneOff
        }

        private init(type: Auth0.FormFieldPaymentConfigChargeOneOff.TypeValue, oneOff: Auth0.FormFieldPaymentConfigChargeOneOffOneOff) {
            self.type = type
            self.oneOff = oneOff
        }
    }
}

extension Auth0.FormFieldPaymentConfigChargeOneOff.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormFieldPaymentConfigChargeOneOff {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oneOff = "ONE_OFF"
    }
}
