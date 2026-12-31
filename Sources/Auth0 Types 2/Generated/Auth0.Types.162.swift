public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamSplunkSink: Hashable, Sendable, JSON.Coded {
        @Named("splunkDomain")
        public var splunkDomain: String
        @Named("splunkPort")
        public var splunkPort: String
        @Named("splunkToken")
        public var splunkToken: String
        @Named("splunkSecure")
        public var splunkSecure: Bool

        public init(splunkDomain: String, splunkPort: String, splunkToken: String, splunkSecure: Bool) {
            self.splunkDomain = splunkDomain
            self.splunkPort = splunkPort
            self.splunkToken = splunkToken
            self.splunkSecure = splunkSecure
        }
    }
}
