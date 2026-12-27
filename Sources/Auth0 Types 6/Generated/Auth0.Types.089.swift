public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVerifiableCredentialTemplatesPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var templates: [Auth0.VerifiableCredentialTemplateResponse]?

        public init(next: String? = nil, templates: [Auth0.VerifiableCredentialTemplateResponse]? = nil) {
            self.next = next
            self.templates = templates
        }
    }
}
