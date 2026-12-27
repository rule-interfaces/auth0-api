public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSegmentsResponseContent: Hashable, Sendable, JSON.Coded {
        public var segments: [Auth0.Segment]
        public var next: String?

        public init(segments: [Auth0.Segment], next: String? = nil) {
            self.segments = segments
            self.next = next
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentRule: Hashable, Sendable, JSON.Coded {
        public var match: Auth0.SegmentMatchConditions?
        public var notMatch: Auth0.SegmentNotMatchConditions?

        public init(match: Auth0.SegmentMatchConditions? = nil, notMatch: Auth0.SegmentNotMatchConditions? = nil) {
            self.match = match
            self.notMatch = notMatch
        }
    }
}
