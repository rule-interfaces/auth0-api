public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationRequestItem: Hashable, Sendable, JSON.Coded {
        public var variationId: String
        public var isControl: Bool
        public var weight: Int64?
        public var segmentId: String?
        public var priority: Int64?
        public var isFallback: Bool?

        public init(variationId: String, isControl: Bool, weight: Int64? = nil, segmentId: String? = nil, priority: Int64? = nil, isFallback: Bool? = nil) {
            self.variationId = variationId
            self.isControl = isControl
            self.weight = weight
            self.segmentId = segmentId
            self.priority = priority
            self.isFallback = isFallback
        }
    }
}
