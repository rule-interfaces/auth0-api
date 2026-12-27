public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationItem: Hashable, Sendable, JSON.Coded {
        public var variationId: String?
        public var variationName: String?
        public var segmentId: String?
        public var segmentName: String?
        public var weight: Int64?
        public var priority: Int64?
        public var isControl: Bool?
        public var isFallback: Bool?
        public var variationSnapshot: JSON?
        public var segmentSnapshot: JSON?

        public init(
            variationId: String? = nil,
            variationName: String? = nil,
            segmentId: String? = nil,
            segmentName: String? = nil,
            weight: Int64? = nil,
            priority: Int64? = nil,
            isControl: Bool? = nil,
            isFallback: Bool? = nil,
            variationSnapshot: JSON? = nil,
            segmentSnapshot: JSON? = nil
        ) {
            self.variationId = variationId
            self.variationName = variationName
            self.segmentId = segmentId
            self.segmentName = segmentName
            self.weight = weight
            self.priority = priority
            self.isControl = isControl
            self.isFallback = isFallback
            self.variationSnapshot = variationSnapshot
            self.segmentSnapshot = segmentSnapshot
        }
    }
}
