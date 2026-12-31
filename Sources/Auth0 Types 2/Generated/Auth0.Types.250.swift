public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionJsonParseJsonParams: Hashable, Sendable, JSON.Coded {
        public var json: String

        public init(json: String) {
            self.json = json
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionJwtDecodeJwtParams: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
