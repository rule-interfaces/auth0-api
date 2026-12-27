public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBrandingResponseContent: Hashable, Sendable, JSON.Coded {
        public var colors: Auth0.BrandingColors?
        public var faviconUrl: String?
        public var logoUrl: String?
        public var font: Auth0.BrandingFont?
        @Rest
        public var additional: [String: JSON]

        public init(colors: Auth0.BrandingColors? = nil, faviconUrl: String? = nil, logoUrl: String? = nil, font: Auth0.BrandingFont? = nil, additional: [String: JSON] = [:]) {
            self.colors = colors
            self.faviconUrl = faviconUrl
            self.logoUrl = logoUrl
            self.font = font
            self.additional = additional
        }
    }
}
