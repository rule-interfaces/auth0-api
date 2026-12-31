public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    public enum FormFieldPaymentConfigCharge: Hashable, Sendable, JSON.Coded {
        indirect case formFieldPaymentConfigChargeOneOff(Auth0.FormFieldPaymentConfigChargeOneOff)
        indirect case subscription(Auth0.FormFieldPaymentConfigCharge.Subscription)
        case other(JSON)
    }
}

extension Auth0.FormFieldPaymentConfigCharge.Subscription.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FormFieldPaymentConfigCharge.Subscription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscription = "SUBSCRIPTION"
    }
}

extension Auth0.FormFieldPaymentConfigCharge {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ONE_OFF") { return .formFieldPaymentConfigChargeOneOff(try Auth0.FormFieldPaymentConfigChargeOneOff.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SUBSCRIPTION") { return .subscription(try Auth0.FormFieldPaymentConfigCharge.Subscription.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formFieldPaymentConfigChargeOneOff(let value): try Auth0.FormFieldPaymentConfigChargeOneOff.coder.json(value)
                case .subscription(let value): try Auth0.FormFieldPaymentConfigCharge.Subscription.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0.FormFieldPaymentConfigCharge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.FormFieldPaymentConfigCharge.Subscription.TypeValue
        public var subscription: JSON

        public init(subscription: JSON) {
            self.subscription = subscription
            self.type = .subscription
        }

        private init(type: Auth0.FormFieldPaymentConfigCharge.Subscription.TypeValue, subscription: JSON) {
            self.type = type
            self.subscription = subscription
        }
    }
}
