public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeFontBodyText: Hashable, Sendable, JSON.Coded {
        public var bold: Bool
        public var size: Double

        public init(bold: Bool, size: Double) {
            self.bold = bold
            self.size = size
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeFontButtonsText: Hashable, Sendable, JSON.Coded {
        public var bold: Bool
        public var size: Double

        public init(bold: Bool, size: Double) {
            self.bold = bold
            self.size = size
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeFontInputLabels: Hashable, Sendable, JSON.Coded {
        public var bold: Bool
        public var size: Double

        public init(bold: Bool, size: Double) {
            self.bold = bold
            self.size = size
        }
    }
}
