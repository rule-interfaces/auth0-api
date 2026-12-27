public import Auth0_Types_1
public import Auth0_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBrandingPhoneProviderResponseContent: Hashable, Sendable, JSON.Coded {
        public var name: Auth0.UpdateBrandingPhoneProviderResponseContent.Name
        public var id: String?
        public var tenant: String?
        public var channel: String?
        public var disabled: Bool?
        public var configuration: Auth0.PhoneProviderConfiguration?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: Auth0.UpdateBrandingPhoneProviderResponseContent.Name,
            id: String? = nil,
            tenant: String? = nil,
            channel: String? = nil,
            disabled: Bool? = nil,
            configuration: Auth0.PhoneProviderConfiguration? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.id = id
            self.tenant = tenant
            self.channel = channel
            self.disabled = disabled
            self.configuration = configuration
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Auth0.UpdateBrandingPhoneProviderResponseContent.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twilio": .twilio
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilio: "twilio"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateBrandingPhoneProviderResponseContent {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case custom
        case other(String)
    }
}
