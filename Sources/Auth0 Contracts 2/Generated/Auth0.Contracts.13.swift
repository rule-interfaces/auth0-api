public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Experimentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experiments: Experiments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts2.Experimentation.Experiments.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListExperimentsResponseContent
            func create(_ request: Auth0Contracts2.Experimentation.Experiments.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateExperimentResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetExperimentResponseContent
            func update(id: String, _ request: Auth0Contracts2.Experimentation.Experiments.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateExperimentResponseContent
            func delete(id: String) async throws(Auth0.Failure)
            func advanceRamp(id: String, _ request: Auth0Contracts2.Experimentation.Experiments.Request.AdvanceRamp) async throws(Auth0.Failure) -> Auth0.AdvanceRampResponseContent
            func validate(id: String) async throws(Auth0.Failure) -> Auth0.ValidateExperimentResponseContent
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments: HTTP.Interface {}

extension Auth0Contracts2.Experimentation.Experiments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experimentation/experiments"
        HTTP.Query.form(Auth0Contracts2.Experimentation.Experiments.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experimentation/experiments"
        HTTP.Body.json(Auth0Contracts2.Experimentation.Experiments.Request.Create.self)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experimentation/experiments"
        \.id
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experimentation/experiments"
        \.id
        HTTP.Body.json(Auth0Contracts2.Experimentation.Experiments.Request.Update.self)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experimentation/experiments"
        \.id
    }
}

extension Auth0Contracts2.Experimentation.Experiments.AdvanceRamp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experimentation/experiments"
        \.id
        "advance-ramp"
        HTTP.Body.json(Auth0Contracts2.Experimentation.Experiments.Request.AdvanceRamp.self)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experimentation/experiments"
        \.id
        "validate"
    }
}

extension Auth0Contracts2.Experimentation.Experiments {
    public enum Request {}
}

extension Auth0Contracts2.Experimentation.Experiments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?
        public var status: Auth0Contracts2.Experimentation.Experiments.Request.ListQuery.Status?
        public var authenticationFlow: String?
        public var featureFlagId: String?

        public init(
            from: String? = nil,
            take: Int64? = nil,
            status: Auth0Contracts2.Experimentation.Experiments.Request.ListQuery.Status? = nil,
            authenticationFlow: String? = nil,
            featureFlagId: String? = nil
        ) {
            self.from = from
            self.take = take
            self.status = status
            self.authenticationFlow = authenticationFlow
            self.featureFlagId = featureFlagId
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var featureFlagId: String
        public var authenticationFlow: Auth0Contracts2.Experimentation.Experiments.Request.Create.AuthenticationFlow
        public var description: String?
        public var defaultConfig: Auth0Contracts2.Experimentation.Experiments.Request.Create.DefaultConfig?
        public var allocationStrategy: Auth0Contracts2.Experimentation.Experiments.Request.Create.AllocationStrategy?
        public var allocations: [Auth0.AllocationRequestItem]?
        public var levels: [Int64]?

        public init(
            name: String,
            featureFlagId: String,
            authenticationFlow: Auth0Contracts2.Experimentation.Experiments.Request.Create.AuthenticationFlow,
            description: String? = nil,
            defaultConfig: Auth0Contracts2.Experimentation.Experiments.Request.Create.DefaultConfig? = nil,
            allocationStrategy: Auth0Contracts2.Experimentation.Experiments.Request.Create.AllocationStrategy? = nil,
            allocations: [Auth0.AllocationRequestItem]? = nil,
            levels: [Int64]? = nil
        ) {
            self.name = name
            self.featureFlagId = featureFlagId
            self.authenticationFlow = authenticationFlow
            self.description = description
            self.defaultConfig = defaultConfig
            self.allocationStrategy = allocationStrategy
            self.allocations = allocations
            self.levels = levels
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var authenticationFlow: Auth0Contracts2.Experimentation.Experiments.Request.Update.AuthenticationFlow?
        public var allocations: [Auth0.AllocationRequestItem]?
        public var defaultConfig: Auth0Contracts2.Experimentation.Experiments.Request.Update.DefaultConfig?
        public var levels: [Int64]?
        public var status: Auth0Contracts2.Experimentation.Experiments.Request.Update.Status?

        public init(
            name: String? = nil,
            description: String? = nil,
            authenticationFlow: Auth0Contracts2.Experimentation.Experiments.Request.Update.AuthenticationFlow? = nil,
            allocations: [Auth0.AllocationRequestItem]? = nil,
            defaultConfig: Auth0Contracts2.Experimentation.Experiments.Request.Update.DefaultConfig? = nil,
            levels: [Int64]? = nil,
            status: Auth0Contracts2.Experimentation.Experiments.Request.Update.Status? = nil
        ) {
            self.name = name
            self.description = description
            self.authenticationFlow = authenticationFlow
            self.allocations = allocations
            self.defaultConfig = defaultConfig
            self.levels = levels
            self.status = status
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvanceRamp: Hashable, Sendable, JSON.Coded {
        public var targetLevel: Int64

        public init(targetLevel: Int64) {
            self.targetLevel = targetLevel
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case active
        case paused
        case completed
        case archived
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Create.AuthenticationFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authentication": .authentication
            case "mfa_enrollment": .mfaEnrollment
            case "mfa_challenge": .mfaChallenge
            case "password_reset": .passwordReset
            case "passkey_enrollment": .passkeyEnrollment
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authentication: "authentication"
        case .mfaEnrollment: "mfa_enrollment"
        case .mfaChallenge: "mfa_challenge"
        case .passwordReset: "password_reset"
        case .passkeyEnrollment: "passkey_enrollment"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Create.DefaultConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tenant": .tenant
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tenant: "tenant"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Create.AllocationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "percentage": .percentage
            case "segment": .segment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "percentage"
        case .segment: "segment"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Create {
    public enum AuthenticationFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentication
        case mfaEnrollment
        case mfaChallenge
        case passwordReset
        case passkeyEnrollment
        case all
        case other(String)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Create {
    public enum DefaultConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tenant
        case flag
        case other(String)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Create {
    public enum AllocationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case segment
        case other(String)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Update.AuthenticationFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authentication": .authentication
            case "mfa_enrollment": .mfaEnrollment
            case "mfa_challenge": .mfaChallenge
            case "password_reset": .passwordReset
            case "passkey_enrollment": .passkeyEnrollment
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authentication: "authentication"
        case .mfaEnrollment: "mfa_enrollment"
        case .mfaChallenge: "mfa_challenge"
        case .passwordReset: "password_reset"
        case .passkeyEnrollment: "passkey_enrollment"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Update.DefaultConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tenant": .tenant
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tenant: "tenant"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            case "completed": .completed
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .completed: "completed"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Update {
    public enum AuthenticationFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentication
        case mfaEnrollment
        case mfaChallenge
        case passwordReset
        case passkeyEnrollment
        case all
        case other(String)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Update {
    public enum DefaultConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tenant
        case flag
        case other(String)
    }
}

extension Auth0Contracts2.Experimentation.Experiments.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case completed
        case archived
        case other(String)
    }
}
