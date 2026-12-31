public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordOptions: Hashable, Sendable, JSON.Coded {
        public var complexity: Auth0.ConnectionPasswordOptionsComplexity?
        public var dictionary: Auth0.ConnectionPasswordOptionsDictionary?
        public var history: Auth0.ConnectionPasswordOptionsHistory?
        public var profileData: Auth0.ConnectionPasswordOptionsProfileData?

        public init(
            complexity: Auth0.ConnectionPasswordOptionsComplexity? = nil,
            dictionary: Auth0.ConnectionPasswordOptionsDictionary? = nil,
            history: Auth0.ConnectionPasswordOptionsHistory? = nil,
            profileData: Auth0.ConnectionPasswordOptionsProfileData? = nil
        ) {
            self.complexity = complexity
            self.dictionary = dictionary
            self.history = history
            self.profileData = profileData
        }
    }
}
