public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgCreatedCloudEvent: Hashable, Sendable, JSON.Coded {
        public let specversion: Auth0.EventStreamCloudEventOrgCreatedCloudEvent.Specversion
        public let type: Auth0.EventStreamCloudEventOrgCreatedCloudEvent.TypeValue
        public var source: String
        public var id: String
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: Auth0.EventStreamCloudEventOrgCreatedData
        public var a0tenant: String
        public var a0stream: String?
        public var a0purpose: String?

        @inline(never)
        public init(
            source: String,
            id: String,
            time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: Auth0.EventStreamCloudEventOrgCreatedData,
            a0tenant: String,
            a0stream: String? = nil,
            a0purpose: String? = nil
        ) {
            self.source = source
            self.id = id
            self.time = time
            self.data = data
            self.a0tenant = a0tenant
            self.a0stream = a0stream
            self.a0purpose = a0purpose
            self.specversion = ._10
            self.type = .organizationCreated
        }

        private init(
            specversion: Auth0.EventStreamCloudEventOrgCreatedCloudEvent.Specversion,
            type: Auth0.EventStreamCloudEventOrgCreatedCloudEvent.TypeValue,
            source: String,
            id: String,
            time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: Auth0.EventStreamCloudEventOrgCreatedData,
            a0tenant: String,
            a0stream: String?,
            a0purpose: String?
        ) {
            self.specversion = specversion
            self.type = type
            self.source = source
            self.id = id
            self.time = time
            self.data = data
            self.a0tenant = a0tenant
            self.a0stream = a0stream
            self.a0purpose = a0purpose
        }
    }
}

extension Auth0.EventStreamCloudEventOrgCreatedCloudEvent.Specversion {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgCreatedCloudEvent.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgCreatedCloudEvent {
    public enum Specversion: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _10 = "1.0"
    }
}

extension Auth0.EventStreamCloudEventOrgCreatedCloudEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationCreated = "organization.created"
    }
}
