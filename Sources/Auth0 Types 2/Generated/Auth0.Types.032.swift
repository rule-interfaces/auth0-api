public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFlowExecutionResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var traceId: String
        public var status: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var journeyId: String?
        public var debug: JSON?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            traceId: String,
            status: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            journeyId: String? = nil,
            debug: JSON? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.traceId = traceId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.journeyId = journeyId
            self.debug = debug
            self.startedAt = startedAt
            self.endedAt = endedAt
        }
    }
}
