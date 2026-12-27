public import Auth0_Types_1
public import Coder
public import IETF_RFC_4291
public import IETF_RFC_791
public import JSON
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBruteForceSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var shields: [Auth0.UpdateBruteForceSettingsResponseContent.Shields]?
        public var allowlist: [Auth0.UpdateBruteForceSettingsResponseContent.Allowlist]?
        public var mode: Auth0.UpdateBruteForceSettingsResponseContent.Mode?
        public var maxAttempts: Int64?
        public var formSubmissionMode: Auth0.UpdateBruteForceSettingsResponseContent.FormSubmissionMode?

        public init(
            enabled: Bool? = nil,
            shields: [Auth0.UpdateBruteForceSettingsResponseContent.Shields]? = nil,
            allowlist: [Auth0.UpdateBruteForceSettingsResponseContent.Allowlist]? = nil,
            mode: Auth0.UpdateBruteForceSettingsResponseContent.Mode? = nil,
            maxAttempts: Int64? = nil,
            formSubmissionMode: Auth0.UpdateBruteForceSettingsResponseContent.FormSubmissionMode? = nil
        ) {
            self.enabled = enabled
            self.shields = shields
            self.allowlist = allowlist
            self.mode = mode
            self.maxAttempts = maxAttempts
            self.formSubmissionMode = formSubmissionMode
        }
    }
}

extension Auth0.UpdateBruteForceSettingsResponseContent.Shields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "user_notification": .userNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .userNotification: "user_notification"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateBruteForceSettingsResponseContent.Allowlist {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .cidr(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .ipv6Cidr(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .cidr(let value): try String.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .ipv6Cidr(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0.UpdateBruteForceSettingsResponseContent.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count_per_identifier_and_ip": .countPerIdentifierAndIp
            case "count_per_identifier": .countPerIdentifier
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .countPerIdentifierAndIp: "count_per_identifier_and_ip"
        case .countPerIdentifier: "count_per_identifier"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateBruteForceSettingsResponseContent.FormSubmissionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Auth0.UpdateBruteForceSettingsResponseContent {
    public enum Shields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case userNotification
        case other(String)
    }
}

extension Auth0.UpdateBruteForceSettingsResponseContent {
    public enum Allowlist: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case cidr(String)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        indirect case ipv6Cidr(String)
        case other(JSON)
    }
}

extension Auth0.UpdateBruteForceSettingsResponseContent {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case countPerIdentifierAndIp
        case countPerIdentifier
        case other(String)
    }
}

extension Auth0.UpdateBruteForceSettingsResponseContent {
    public enum FormSubmissionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
