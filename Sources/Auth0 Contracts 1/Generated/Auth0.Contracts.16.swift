public import Auth0_Types
public import Auth0_Types_2
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4291
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension Auth0Contracts1.AttackProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BruteForceProtection: BruteForceProtection.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetBruteForceSettingsResponseContent
            func update(_ request: Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateBruteForceSettingsResponseContent
        }
    }
}

extension Auth0Contracts1.AttackProtection.BruteForceProtection: HTTP.Interface {}

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/attack-protection/brute-force-protection"
    }
}

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/attack-protection/brute-force-protection"
        HTTP.Body.json(Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.self)
    }
}

extension Auth0Contracts1.AttackProtection.BruteForceProtection {
    public enum Request {}
}

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var shields: [Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Shields]?
        public var allowlist: [Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Allowlist]?
        public var mode: Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Mode?
        public var maxAttempts: Int64?
        public var formSubmissionMode: Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.FormSubmissionMode?

        public init(
            enabled: Bool? = nil,
            shields: [Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Shields]? = nil,
            allowlist: [Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Allowlist]? = nil,
            mode: Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Mode? = nil,
            maxAttempts: Int64? = nil,
            formSubmissionMode: Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.FormSubmissionMode? = nil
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

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Shields {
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

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Allowlist {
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

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.Mode {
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

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update.FormSubmissionMode {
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

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update {
    public enum Shields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case userNotification
        case other(String)
    }
}

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update {
    public enum Allowlist: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case cidr(String)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        indirect case ipv6Cidr(String)
        case other(JSON)
    }
}

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case countPerIdentifierAndIp
        case countPerIdentifier
        case other(String)
    }
}

extension Auth0Contracts1.AttackProtection.BruteForceProtection.Request.Update {
    public enum FormSubmissionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
