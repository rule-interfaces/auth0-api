public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SupplementalSignals: SupplementalSignals.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetSupplementalSignalsResponseContent
            func update(_ request: Auth0Contracts4.SupplementalSignals.Request.Update) async throws(Auth0.Failure) -> Auth0.PatchSupplementalSignalsResponseContent
        }
    }
}

extension Auth0Contracts4.SupplementalSignals: HTTP.Interface {}

extension Auth0Contracts4.SupplementalSignals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/supplemental-signals"
    }
}

extension Auth0Contracts4.SupplementalSignals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/supplemental-signals"
        HTTP.Body.json(Auth0Contracts4.SupplementalSignals.Request.Update.self)
    }
}

extension Auth0Contracts4.SupplementalSignals {
    public enum Request {}
}

extension Auth0Contracts4.SupplementalSignals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var akamaiEnabled: Bool

        public init(akamaiEnabled: Bool) {
            self.akamaiEnabled = akamaiEnabled
        }
    }
}
