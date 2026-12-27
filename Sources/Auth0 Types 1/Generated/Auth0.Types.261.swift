public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreatedPreviousObject1OptionsAttributeMap: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?
        public var userinfoScope: String?
        public var mappingMode: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1OptionsAttributeMap.MappingMode?

        public init(attributes: JSON? = nil, userinfoScope: String? = nil, mappingMode: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1OptionsAttributeMap.MappingMode? = nil) {
            self.attributes = attributes
            self.userinfoScope = userinfoScope
            self.mappingMode = mappingMode
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1OptionsAttributeMap.MappingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic_profile": .basicProfile
            case "use_map": .useMap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicProfile: "basic_profile"
        case .useMap: "use_map"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject1OptionsAttributeMap {
    public enum MappingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicProfile
        case useMap
        case other(String)
    }
}
