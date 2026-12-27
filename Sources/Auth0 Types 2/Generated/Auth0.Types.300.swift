public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupUpdatedPreviousObject0: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Auth0.EventStreamCloudEventGroupUpdatedPreviousObject0.TypeValue
        public var connectionId: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalId: String?

        public init(
            id: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            connectionId: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.connectionId = connectionId
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.type = .connection
        }

        private init(
            id: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Auth0.EventStreamCloudEventGroupUpdatedPreviousObject0.TypeValue,
            connectionId: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String?
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.type = type
            self.connectionId = connectionId
            self.updatedAt = updatedAt
            self.externalId = externalId
        }
    }
}

extension Auth0.EventStreamCloudEventGroupUpdatedPreviousObject0.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupUpdatedPreviousObject0 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connection
    }
}
