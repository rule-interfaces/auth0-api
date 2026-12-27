public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEvent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var source: String?
        public var specversion: String?
        public var type: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var data: JSON?

        public init(id: String? = nil, source: String? = nil, specversion: String? = nil, type: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, data: JSON? = nil) {
            self.id = id
            self.source = source
            self.specversion = specversion
            self.type = type
            self.time = time
            self.data = data
        }
    }
}
