public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionHubspotEnrollContact: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionHubspotEnrollContact.TypeValue
        public let action: Auth0.FlowActionHubspotEnrollContact.Action
        public var params: Auth0.FlowActionHubspotEnrollContactParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionHubspotEnrollContactParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .hubspot
            self.action = .enrollContact
        }

        private init(
            id: String,
            type: Auth0.FlowActionHubspotEnrollContact.TypeValue,
            action: Auth0.FlowActionHubspotEnrollContact.Action,
            params: Auth0.FlowActionHubspotEnrollContactParams,
            alias: String?,
            allowFailure: Bool?,
            maskOutput: Bool?
        ) {
            self.id = id
            self.type = type
            self.action = action
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
        }
    }
}

extension Auth0.FlowActionHubspotEnrollContact.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionHubspotEnrollContact.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionHubspotEnrollContact {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hubspot = "HUBSPOT"
    }
}

extension Auth0.FlowActionHubspotEnrollContact {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enrollContact = "ENROLL_CONTACT"
    }
}
