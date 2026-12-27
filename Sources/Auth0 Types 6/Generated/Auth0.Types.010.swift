public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewCimdMetadataResponseContent: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var errors: [String]?
        public var validation: Auth0.CimdValidationResult?
        public var mappedFields: Auth0.CimdMappedClientFields?
        @Rest
        public var additional: [String: JSON]

        public init(
            clientId: String? = nil,
            errors: [String]? = nil,
            validation: Auth0.CimdValidationResult? = nil,
            mappedFields: Auth0.CimdMappedClientFields? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.clientId = clientId
            self.errors = errors
            self.validation = validation
            self.mappedFields = mappedFields
            self.additional = additional
        }
    }
}
