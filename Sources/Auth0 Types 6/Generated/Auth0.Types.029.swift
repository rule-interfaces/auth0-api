public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEventStreamsResponseContent: Hashable, Sendable, JSON.Coded {
        @Named("eventStreams")
        public var eventStreams: [Auth0.EventStreamResponseContent]?
        public var next: String?
        @Rest
        public var additional: [String: JSON]

        public init(eventStreams: [Auth0.EventStreamResponseContent]? = nil, next: String? = nil, additional: [String: JSON] = [:]) {
            self.eventStreams = eventStreams
            self.next = next
            self.additional = additional
        }
    }
}
