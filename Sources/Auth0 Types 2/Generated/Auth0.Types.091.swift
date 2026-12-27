public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSupplementalSignalsResponseContent: Hashable, Sendable, JSON.Coded {
        public var akamaiEnabled: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(akamaiEnabled: Bool? = nil, additional: [String: JSON] = [:]) {
            self.akamaiEnabled = akamaiEnabled
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchSupplementalSignalsResponseContent: Hashable, Sendable, JSON.Coded {
        public var akamaiEnabled: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(akamaiEnabled: Bool? = nil, additional: [String: JSON] = [:]) {
            self.akamaiEnabled = akamaiEnabled
            self.additional = additional
        }
    }
}
