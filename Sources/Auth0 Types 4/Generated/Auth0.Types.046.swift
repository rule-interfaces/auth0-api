public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormEndingNode: Hashable, Sendable, JSON.Coded {
        public var redirection: Auth0.FormEndingNodeRedirection?
        public var afterSubmit: Auth0.FormEndingNodeAfterSubmit?
        public var coordinates: Auth0.FormNodeCoordinates?
        public var resumeFlow: Bool?

        public init(redirection: Auth0.FormEndingNodeRedirection? = nil, afterSubmit: Auth0.FormEndingNodeAfterSubmit? = nil, coordinates: Auth0.FormNodeCoordinates? = nil, resumeFlow: Bool? = nil) {
            self.redirection = redirection
            self.afterSubmit = afterSubmit
            self.coordinates = coordinates
            self.resumeFlow = resumeFlow
        }
    }
}
