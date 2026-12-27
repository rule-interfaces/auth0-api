public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts2.Guardian {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Auth0.Failure) -> [Auth0Contracts2.Guardian.Policies.Reply.List]
            func replace(_ request: [Auth0Contracts2.Guardian.Policies.Request.ReplaceBody]) async throws(Auth0.Failure) -> [Auth0Contracts2.Guardian.Policies.Reply.Replace]
        }
    }
}

extension Auth0Contracts2.Guardian.Policies: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/policies"
    }
}

extension Auth0Contracts2.Guardian.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/policies"
        HTTP.Body.json([Auth0Contracts2.Guardian.Policies.Request.ReplaceBody].self)
    }
}

extension Auth0Contracts2.Guardian.Policies {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Policies.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allApplications
        case confidenceScore
        case other(String)
    }
}

extension Auth0Contracts2.Guardian.Policies {
    public enum Reply {}
}

extension Auth0Contracts2.Guardian.Policies.Reply {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allApplications
        case confidenceScore
        case other(String)
    }
}

extension Auth0Contracts2.Guardian.Policies.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allApplications
        case confidenceScore
        case other(String)
    }
}

extension Auth0Contracts2.Guardian.Policies.Reply.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all-applications": .allApplications
            case "confidence-score": .confidenceScore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allApplications: "all-applications"
        case .confidenceScore: "confidence-score"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Guardian.Policies.Request.ReplaceBody {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all-applications": .allApplications
            case "confidence-score": .confidenceScore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allApplications: "all-applications"
        case .confidenceScore: "confidence-score"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Guardian.Policies.Reply.Replace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all-applications": .allApplications
            case "confidence-score": .confidenceScore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allApplications: "all-applications"
        case .confidenceScore: "confidence-score"
        case .other(let value): value
        }
    }
}
