public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormSummary: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var embeddedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            id: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            embeddedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.embeddedAt = embeddedAt
            self.submittedAt = submittedAt
        }
    }
}
