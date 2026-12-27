public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AculHeadTag: Hashable, Sendable, JSON.Coded {
        public var tag: String?
        public var attributes: JSON?
        public var content: String?
        @Rest
        public var additional: [String: JSON]

        public init(tag: String? = nil, attributes: JSON? = nil, content: String? = nil, additional: [String: JSON] = [:]) {
            self.tag = tag
            self.attributes = attributes
            self.content = content
            self.additional = additional
        }
    }
}
