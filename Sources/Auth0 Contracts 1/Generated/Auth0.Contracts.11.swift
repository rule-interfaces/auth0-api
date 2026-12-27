public import Auth0_Types
public import Auth0_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Auth0Contracts1.Anomaly.Blocks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func get(id: Auth0.AnomalyIPFormatForm) async throws(Auth0.Failure)
            func delete(id: Auth0.AnomalyIPFormatForm) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Anomaly.Blocks.Ips: HTTP.Interface {}

extension Auth0Contracts1.Anomaly.Blocks.Ips.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/anomaly/blocks/ips"
        HTTP.Segment.form(Auth0.AnomalyIPFormatForm.self)
    }
}

extension Auth0Contracts1.Anomaly.Blocks.Ips.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/anomaly/blocks/ips"
        HTTP.Segment.form(Auth0.AnomalyIPFormatForm.self)
    }
}
