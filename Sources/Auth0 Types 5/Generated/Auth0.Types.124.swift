public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLogStreamHttpRequestBody: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.CreateLogStreamHttpRequestBody.TypeValue
        public var sink: Auth0.LogStreamHttpSink
        public var name: String?
        @Named("isPriority")
        public var isPriority: Bool?
        public var filters: [Auth0.LogStreamFilter]?
        public var piiConfig: Auth0.LogStreamPiiConfig?
        @Named("startFrom")
        public var startFrom: String?

        public init(
            sink: Auth0.LogStreamHttpSink,
            name: String? = nil,
            isPriority: Bool? = nil,
            filters: [Auth0.LogStreamFilter]? = nil,
            piiConfig: Auth0.LogStreamPiiConfig? = nil,
            startFrom: String? = nil
        ) {
            self.sink = sink
            self.name = name
            self.isPriority = isPriority
            self.filters = filters
            self.piiConfig = piiConfig
            self.startFrom = startFrom
            self.type = .http
        }

        private init(
            type: Auth0.CreateLogStreamHttpRequestBody.TypeValue,
            sink: Auth0.LogStreamHttpSink,
            name: String?,
            isPriority: Bool?,
            filters: [Auth0.LogStreamFilter]?,
            piiConfig: Auth0.LogStreamPiiConfig?,
            startFrom: String?
        ) {
            self.type = type
            self.sink = sink
            self.name = name
            self.isPriority = isPriority
            self.filters = filters
            self.piiConfig = piiConfig
            self.startFrom = startFrom
        }
    }
}

extension Auth0.CreateLogStreamHttpRequestBody.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.CreateLogStreamHttpRequestBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}
