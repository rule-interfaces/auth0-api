public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsDeviceFlow: Hashable, Sendable, JSON.Coded {
        public var charset: Auth0.TenantSettingsDeviceFlow.Charset?
        public var mask: String?

        public init(charset: Auth0.TenantSettingsDeviceFlow.Charset? = nil, mask: String? = nil) {
            self.charset = charset
            self.mask = mask
        }
    }
}

extension Auth0.TenantSettingsDeviceFlow.Charset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "base20": .base20
            case "digits": .digits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base20: "base20"
        case .digits: "digits"
        case .other(let value): value
        }
    }
}

extension Auth0.TenantSettingsDeviceFlow {
    public enum Charset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base20
        case digits
        case other(String)
    }
}
