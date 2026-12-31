public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamSubscription: Hashable, Sendable, JSON.Coded {
        public var eventType: String?

        public init(eventType: String? = nil) {
            self.eventType = eventType
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetVariationResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var featureFlagId: String
        public var name: String
        public var overrides: [String: JSON]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            featureFlagId: String,
            name: String,
            overrides: [String: JSON],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.featureFlagId = featureFlagId
            self.name = name
            self.overrides = overrides
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}
