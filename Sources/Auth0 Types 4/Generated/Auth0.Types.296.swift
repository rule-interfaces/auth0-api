public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldPaymentConfigFields: Hashable, Sendable, JSON.Coded {
        public var cardNumber: Auth0.FormFieldPaymentConfigFieldProperties?
        public var expirationDate: Auth0.FormFieldPaymentConfigFieldProperties?
        public var securityCode: Auth0.FormFieldPaymentConfigFieldProperties?
        public var trustmarks: Bool?

        public init(
            cardNumber: Auth0.FormFieldPaymentConfigFieldProperties? = nil,
            expirationDate: Auth0.FormFieldPaymentConfigFieldProperties? = nil,
            securityCode: Auth0.FormFieldPaymentConfigFieldProperties? = nil,
            trustmarks: Bool? = nil
        ) {
            self.cardNumber = cardNumber
            self.expirationDate = expirationDate
            self.securityCode = securityCode
            self.trustmarks = trustmarks
        }
    }
}
