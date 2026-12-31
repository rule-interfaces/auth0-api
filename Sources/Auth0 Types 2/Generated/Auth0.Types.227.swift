public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MdlPresentationProperties: Hashable, Sendable, JSON.Coded {
        public var familyName: Bool?
        public var givenName: Bool?
        public var birthDate: Bool?
        public var issueDate: Bool?
        public var expiryDate: Bool?
        public var issuingCountry: Bool?
        public var issuingAuthority: Bool?
        public var portrait: Bool?
        public var drivingPrivileges: Bool?
        public var residentAddress: Bool?
        public var portraitCaptureDate: Bool?
        public var ageInYears: Bool?
        public var ageBirthYear: Bool?
        public var issuingJurisdiction: Bool?
        public var nationality: Bool?
        public var residentCity: Bool?
        public var residentState: Bool?
        public var residentPostalCode: Bool?
        public var residentCountry: Bool?
        public var familyNameNationalCharacter: Bool?
        public var givenNameNationalCharacter: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            familyName: Bool? = nil,
            givenName: Bool? = nil,
            birthDate: Bool? = nil,
            issueDate: Bool? = nil,
            expiryDate: Bool? = nil,
            issuingCountry: Bool? = nil,
            issuingAuthority: Bool? = nil,
            portrait: Bool? = nil,
            drivingPrivileges: Bool? = nil,
            residentAddress: Bool? = nil,
            portraitCaptureDate: Bool? = nil,
            ageInYears: Bool? = nil,
            ageBirthYear: Bool? = nil,
            issuingJurisdiction: Bool? = nil,
            nationality: Bool? = nil,
            residentCity: Bool? = nil,
            residentState: Bool? = nil,
            residentPostalCode: Bool? = nil,
            residentCountry: Bool? = nil,
            familyNameNationalCharacter: Bool? = nil,
            givenNameNationalCharacter: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.familyName = familyName
            self.givenName = givenName
            self.birthDate = birthDate
            self.issueDate = issueDate
            self.expiryDate = expiryDate
            self.issuingCountry = issuingCountry
            self.issuingAuthority = issuingAuthority
            self.portrait = portrait
            self.drivingPrivileges = drivingPrivileges
            self.residentAddress = residentAddress
            self.portraitCaptureDate = portraitCaptureDate
            self.ageInYears = ageInYears
            self.ageBirthYear = ageBirthYear
            self.issuingJurisdiction = issuingJurisdiction
            self.nationality = nationality
            self.residentCity = residentCity
            self.residentState = residentState
            self.residentPostalCode = residentPostalCode
            self.residentCountry = residentCountry
            self.familyNameNationalCharacter = familyNameNationalCharacter
            self.givenNameNationalCharacter = givenNameNationalCharacter
            self.additional = additional
        }
    }
}
