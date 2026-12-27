public import Auth0_Types_1
public import Auth0_Types_2
public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileBrandingProperties: Hashable, Sendable, JSON.Coded {
        public var logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var colors: Auth0.SelfServiceProfileBrandingColors?
        @Rest
        public var additional: [String: JSON]

        public init(logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, colors: Auth0.SelfServiceProfileBrandingColors? = nil, additional: [String: JSON] = [:]) {
            self.logoUrl = logoUrl
            self.colors = colors
            self.additional = additional
        }
    }
}
