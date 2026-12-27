public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormStartNode: Hashable, Sendable, JSON.Coded {
        public var hiddenFields: [Auth0.FormHiddenField]?
        public var nextNode: Auth0.FormNodePointer?
        public var coordinates: Auth0.FormNodeCoordinates?

        public init(hiddenFields: [Auth0.FormHiddenField]? = nil, nextNode: Auth0.FormNodePointer? = nil, coordinates: Auth0.FormNodeCoordinates? = nil) {
            self.hiddenFields = hiddenFields
            self.nextNode = nextNode
            self.coordinates = coordinates
        }
    }
}
