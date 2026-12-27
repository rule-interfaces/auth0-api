public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventContextRequestGeo: Hashable, Sendable, JSON.Coded {
        public var continentCode: String?
        public var countryCode: String?
        public var countryName: String?
        public var latitude: Double?
        public var longitude: Double?
        public var subdivisionCode: String?
        public var subdivisionName: String?
        public var cityName: String?
        public var timeZone: String?

        public init(
            continentCode: String? = nil,
            countryCode: String? = nil,
            countryName: String? = nil,
            latitude: Double? = nil,
            longitude: Double? = nil,
            subdivisionCode: String? = nil,
            subdivisionName: String? = nil,
            cityName: String? = nil,
            timeZone: String? = nil
        ) {
            self.continentCode = continentCode
            self.countryCode = countryCode
            self.countryName = countryName
            self.latitude = latitude
            self.longitude = longitude
            self.subdivisionCode = subdivisionCode
            self.subdivisionName = subdivisionName
            self.cityName = cityName
            self.timeZone = timeZone
        }
    }
}
