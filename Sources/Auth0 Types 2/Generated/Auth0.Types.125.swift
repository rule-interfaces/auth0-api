public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamDeliveryAttempt: Hashable, Sendable, JSON.Coded {
        public let status: Auth0.EventStreamDeliveryAttempt.Status
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var errorMessage: String?
        public var duration: Double?

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, errorMessage: String? = nil, duration: Double? = nil) {
            self.timestamp = timestamp
            self.errorMessage = errorMessage
            self.duration = duration
            self.status = .failed
        }

        private init(status: Auth0.EventStreamDeliveryAttempt.Status, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, errorMessage: String?, duration: Double?) {
            self.status = status
            self.timestamp = timestamp
            self.errorMessage = errorMessage
            self.duration = duration
        }
    }
}

extension Auth0.EventStreamDeliveryAttempt.Status {
    public var description: String { rawValue }
}

extension Auth0.EventStreamDeliveryAttempt {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}
