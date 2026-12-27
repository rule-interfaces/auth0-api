public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionExecutionResult: Hashable, Sendable, JSON.Coded {
        public var actionName: String?
        public var error: Auth0.ActionError?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            actionName: String? = nil,
            error: Auth0.ActionError? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.actionName = actionName
            self.error = error
            self.startedAt = startedAt
            self.endedAt = endedAt
        }
    }
}
