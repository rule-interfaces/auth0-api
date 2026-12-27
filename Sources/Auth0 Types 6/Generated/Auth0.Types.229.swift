public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormFieldPaymentConfig: Hashable, Sendable, JSON.Coded {
        public var charge: Auth0.FormFieldPaymentConfigCharge
        public var credentials: Auth0.FormFieldPaymentConfigCredentials
        public var provider: String?
        public var customer: JSON?
        public var fields: Auth0.FormFieldPaymentConfigFields?

        public init(
            charge: Auth0.FormFieldPaymentConfigCharge,
            credentials: Auth0.FormFieldPaymentConfigCredentials,
            provider: String? = nil,
            customer: JSON? = nil,
            fields: Auth0.FormFieldPaymentConfigFields? = nil
        ) {
            self.charge = charge
            self.credentials = credentials
            self.provider = provider
            self.customer = customer
            self.fields = fields
        }
    }
}
