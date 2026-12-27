public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamSegmentSinkWriteKey: Hashable, Sendable, JSON.Coded {
        @Named("segmentWriteKey")
        public var segmentWriteKey: String

        public init(segmentWriteKey: String) {
            self.segmentWriteKey = segmentWriteKey
        }
    }
}
