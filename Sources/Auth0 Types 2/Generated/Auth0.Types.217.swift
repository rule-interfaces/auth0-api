public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamMixpanelSink: Hashable, Sendable, JSON.Coded {
        @Named("mixpanelRegion")
        public var mixpanelRegion: Auth0.LogStreamMixpanelSink.MixpanelRegion
        @Named("mixpanelProjectId")
        public var mixpanelProjectId: String
        @Named("mixpanelServiceAccountUsername")
        public var mixpanelServiceAccountUsername: String
        @Named("mixpanelServiceAccountPassword")
        public var mixpanelServiceAccountPassword: String

        public init(mixpanelRegion: Auth0.LogStreamMixpanelSink.MixpanelRegion, mixpanelProjectId: String, mixpanelServiceAccountUsername: String, mixpanelServiceAccountPassword: String) {
            self.mixpanelRegion = mixpanelRegion
            self.mixpanelProjectId = mixpanelProjectId
            self.mixpanelServiceAccountUsername = mixpanelServiceAccountUsername
            self.mixpanelServiceAccountPassword = mixpanelServiceAccountPassword
        }
    }
}

extension Auth0.LogStreamMixpanelSink.MixpanelRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .other(let value): value
        }
    }
}

extension Auth0.LogStreamMixpanelSink {
    public enum MixpanelRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case other(String)
    }
}
