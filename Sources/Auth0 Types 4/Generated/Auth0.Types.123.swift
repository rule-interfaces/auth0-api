public import Auth0_Types_1
public import Auth0_Types_2
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamHttpSink: Hashable, Sendable, JSON.Coded {
        @Named("httpEndpoint")
        public var httpEndpoint: String
        @Named("httpAuthorization")
        public var httpAuthorization: String?
        @Named("httpContentFormat")
        public var httpContentFormat: Auth0.LogStreamHttpSink.HttpContentFormat?
        @Named("httpContentType")
        public var httpContentType: String?
        @Named("httpCustomHeaders")
        public var httpCustomHeaders: [Auth0.HttpCustomHeader]?

        public init(
            httpEndpoint: String,
            httpAuthorization: String? = nil,
            httpContentFormat: Auth0.LogStreamHttpSink.HttpContentFormat? = nil,
            httpContentType: String? = nil,
            httpCustomHeaders: [Auth0.HttpCustomHeader]? = nil
        ) {
            self.httpEndpoint = httpEndpoint
            self.httpAuthorization = httpAuthorization
            self.httpContentFormat = httpContentFormat
            self.httpContentType = httpContentType
            self.httpCustomHeaders = httpCustomHeaders
        }
    }
}

extension Auth0.LogStreamHttpSink.HttpContentFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JSONARRAY": .jsonarray
            case "JSONLINES": .jsonlines
            case "JSONOBJECT": .jsonobject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jsonarray: "JSONARRAY"
        case .jsonlines: "JSONLINES"
        case .jsonobject: "JSONOBJECT"
        case .other(let value): value
        }
    }
}

extension Auth0.LogStreamHttpSink {
    public enum HttpContentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jsonarray
        case jsonlines
        case jsonobject
        case other(String)
    }
}
