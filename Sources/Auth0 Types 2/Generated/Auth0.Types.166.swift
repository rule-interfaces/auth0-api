public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogLocationInfo: Hashable, Sendable, JSON.Coded {
        public var countryCode: String?
        public var countryCode3: String?
        public var countryName: String?
        public var cityName: String?
        public var latitude: Double?
        public var longitude: Double?
        public var timeZone: String?
        public var continentCode: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            countryCode: String? = nil,
            countryCode3: String? = nil,
            countryName: String? = nil,
            cityName: String? = nil,
            latitude: Double? = nil,
            longitude: Double? = nil,
            timeZone: String? = nil,
            continentCode: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.countryCode = countryCode
            self.countryCode3 = countryCode3
            self.countryName = countryName
            self.cityName = cityName
            self.latitude = latitude
            self.longitude = longitude
            self.timeZone = timeZone
            self.continentCode = continentCode
            self.additional = additional
        }
    }
}
