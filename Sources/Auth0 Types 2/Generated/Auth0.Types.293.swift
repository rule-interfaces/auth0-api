public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionStripeAddress: Hashable, Sendable, JSON.Coded {
        public var line1: String?
        public var line2: String?
        @Named("postalCode")
        public var postalCode: String?
        public var city: String?
        public var state: String?
        public var country: String?

        public init(line1: String? = nil, line2: String? = nil, postalCode: String? = nil, city: String? = nil, state: String? = nil, country: String? = nil) {
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.city = city
            self.state = state
            self.country = country
        }
    }
}
