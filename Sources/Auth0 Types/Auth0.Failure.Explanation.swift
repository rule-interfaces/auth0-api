public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: Swift.String?
        @Named("errorCode")
        public var code: Swift.String?
        public var message: Swift.String?

        public init(error: Swift.String? = nil, code: Swift.String? = nil, message: Swift.String? = nil) {
            self.error = error
            self.code = code
            self.message = message
        }
    }
}
