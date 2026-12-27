public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamDatadogSink: Hashable, Sendable, JSON.Coded {
        @Named("datadogApiKey")
        public var datadogApiKey: String
        @Named("datadogRegion")
        public var datadogRegion: Auth0.LogStreamDatadogSink.DatadogRegion

        public init(datadogApiKey: String, datadogRegion: Auth0.LogStreamDatadogSink.DatadogRegion) {
            self.datadogApiKey = datadogApiKey
            self.datadogRegion = datadogRegion
        }
    }
}

extension Auth0.LogStreamDatadogSink.DatadogRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            case "us3": .us3
            case "us5": .us5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .us3: "us3"
        case .us5: "us5"
        case .other(let value): value
        }
    }
}

extension Auth0.LogStreamDatadogSink {
    public enum DatadogRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case us3
        case us5
        case other(String)
    }
}
