public import Auth0_Types_1

extension Auth0 {
    @frozen public struct Token: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Auth0.Token: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Auth0.Token: LosslessStringConvertible {
    public init(_ description: Swift.String) {
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}
