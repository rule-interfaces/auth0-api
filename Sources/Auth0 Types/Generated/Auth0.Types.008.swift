public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateActionBindingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var bindings: [Auth0.ActionBinding]?

        public init(bindings: [Auth0.ActionBinding]? = nil) {
            self.bindings = bindings
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBrandingPhoneProvidersResponseContent: Hashable, Sendable, JSON.Coded {
        public var providers: [Auth0.PhoneProviderSchemaMasked]?

        public init(providers: [Auth0.PhoneProviderSchemaMasked]? = nil) {
            self.providers = providers
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPhoneTemplatesResponseContent: Hashable, Sendable, JSON.Coded {
        public var templates: [Auth0.PhoneTemplate]?

        public init(templates: [Auth0.PhoneTemplate]? = nil) {
            self.templates = templates
        }
    }
}
