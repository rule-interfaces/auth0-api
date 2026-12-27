public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionPipedriveAddPerson: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.FlowActionPipedriveAddPerson.TypeValue
        public let action: Auth0.FlowActionPipedriveAddPerson.Action
        public var params: Auth0.FlowActionPipedriveAddPersonParams
        public var alias: String?
        public var allowFailure: Bool?
        public var maskOutput: Bool?

        public init(id: String, params: Auth0.FlowActionPipedriveAddPersonParams, alias: String? = nil, allowFailure: Bool? = nil, maskOutput: Bool? = nil) {
            self.id = id
            self.params = params
            self.alias = alias
            self.allowFailure = allowFailure
            self.maskOutput = maskOutput
            self.type = .pipedrive
            self.action = .addPerson
        }

        private init(
            id: String,
            type: Auth0.FlowActionPipedriveAddPerson.TypeValue,
            action: Auth0.FlowActionPipedriveAddPerson.Action,
            params: Auth0.FlowActionPipedriveAddPersonParams,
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

extension Auth0.FlowActionPipedriveAddPerson.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.FlowActionPipedriveAddPerson.Action {
    public var description: String { rawValue }
}

extension Auth0.FlowActionPipedriveAddPerson {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipedrive = "PIPEDRIVE"
    }
}

extension Auth0.FlowActionPipedriveAddPerson {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addPerson = "ADD_PERSON"
    }
}
