public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterCimdClientResponseContent: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var mappedFields: Auth0.CimdMappedClientFields
        public var validation: Auth0.CimdValidationResult
        @Rest
        public var additional: [String: JSON]

        public init(clientId: String, mappedFields: Auth0.CimdMappedClientFields, validation: Auth0.CimdValidationResult, additional: [String: JSON] = [:]) {
            self.clientId = clientId
            self.mappedFields = mappedFields
            self.validation = validation
            self.additional = additional
        }
    }
}
