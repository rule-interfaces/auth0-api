public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupCreatedPreviousObject1: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Auth0.EventStreamCloudEventGroupCreatedPreviousObject1.TypeValue
        public var organizationId: String
        public var externalId: String?

        public init(id: String, name: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, organizationId: String, externalId: String? = nil) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.organizationId = organizationId
            self.externalId = externalId
            self.type = .organization
        }

        private init(
            id: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Auth0.EventStreamCloudEventGroupCreatedPreviousObject1.TypeValue,
            organizationId: String,
            externalId: String?
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.type = type
            self.organizationId = organizationId
            self.externalId = externalId
        }
    }
}

extension Auth0.EventStreamCloudEventGroupCreatedPreviousObject1.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupCreatedPreviousObject1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}
