public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionPipedriveAddOrganization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionPipedriveAddOrganization.TypeValue
        public let action: Auth0.FlowActionPipedriveAddOrganization.Action
        public var params: Auth0.FlowActionPipedriveAddOrganizationParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionPipedriveAddOrganizationParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .pipedrive
            self.action = .addOrganization
        }

        private init(
            id: String,
            type: Auth0.FlowActionPipedriveAddOrganization.TypeValue,
            action: Auth0.FlowActionPipedriveAddOrganization.Action,
            params: Auth0.FlowActionPipedriveAddOrganizationParams,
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

extension Auth0.FlowActionPipedriveAddOrganization.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionPipedriveAddOrganization.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionPipedriveAddOrganization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipedrive = "PIPEDRIVE"
    }
}

extension Auth0.FlowActionPipedriveAddOrganization {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addOrganization = "ADD_ORGANIZATION"
    }
}
