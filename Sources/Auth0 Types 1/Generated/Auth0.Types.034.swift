public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvanceRampResponseContent: Hashable, Sendable, JSON.Coded {
        public var experimentId: String
        public var fromLevel: Int64
        public var toLevel: Int64
        public var currentLevel: Int64

        public init(experimentId: String, fromLevel: Int64, toLevel: Int64, currentLevel: Int64) {
            self.experimentId = experimentId
            self.fromLevel = fromLevel
            self.toLevel = toLevel
            self.currentLevel = currentLevel
        }
    }
}
