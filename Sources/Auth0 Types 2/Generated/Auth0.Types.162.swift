public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamSumoSink: Hashable, Sendable, JSON.Coded {
        @Named("sumoSourceAddress")
        public var sumoSourceAddress: String

        public init(sumoSourceAddress: String) {
            self.sumoSourceAddress = sumoSourceAddress
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamSegmentSink: Hashable, Sendable, JSON.Coded {
        @Named("segmentWriteKey")
        public var segmentWriteKey: String?

        public init(segmentWriteKey: String? = nil) {
            self.segmentWriteKey = segmentWriteKey
        }
    }
}
