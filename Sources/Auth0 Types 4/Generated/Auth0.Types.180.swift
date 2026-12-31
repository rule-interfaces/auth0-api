public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionSendgridSendEmailParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var from: Auth0.FlowActionSendgridSendEmailParamsPerson
        public var personalizations: [JSON]
        @Rest
        public var additional: [String: JSON]

        public init(connectionId: String, from: Auth0.FlowActionSendgridSendEmailParamsPerson, personalizations: [JSON], additional: [String: JSON] = [:]) {
            self.connectionId = connectionId
            self.from = from
            self.personalizations = personalizations
            self.additional = additional
        }
    }
}
