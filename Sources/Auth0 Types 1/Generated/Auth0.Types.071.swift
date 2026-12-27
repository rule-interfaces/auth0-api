public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandingThemeFontLinks: Hashable, Sendable, JSON.Coded {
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
    public struct BrandingThemeFontSubtitle: Hashable, Sendable, JSON.Coded {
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
    public struct BrandingThemeFontTitle: Hashable, Sendable, JSON.Coded {
        public var bold: Bool
        public var size: Double

        public init(bold: Bool, size: Double) {
            self.bold = bold
            self.size = size
        }
    }
}
