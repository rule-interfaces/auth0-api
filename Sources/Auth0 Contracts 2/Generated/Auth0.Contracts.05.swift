public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeviceCredentials: DeviceCredentials.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts2.DeviceCredentials.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListDeviceCredentialsResponseContent
            func create(_ request: Auth0Contracts2.DeviceCredentials.Request.Create) async throws(Auth0.Failure) -> Auth0.CreatePublicKeyDeviceCredentialResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.DeviceCredentials: HTTP.Interface {}

extension Auth0Contracts2.DeviceCredentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/device-credentials"
        HTTP.Query.form(Auth0Contracts2.DeviceCredentials.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.DeviceCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/device-credentials"
        HTTP.Body.json(Auth0Contracts2.DeviceCredentials.Request.Create.self)
    }
}

extension Auth0Contracts2.DeviceCredentials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/device-credentials"
        \.id
    }
}

extension Auth0Contracts2.DeviceCredentials {
    public enum Request {}
}

extension Auth0Contracts2.DeviceCredentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var includeTotals: Bool?
        public var fields: String?
        public var includeFields: Bool?
        public var userId: String?
        public var clientId: String?
        public var type: Auth0Contracts2.DeviceCredentials.Request.ListQuery.TypeValue?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            includeTotals: Bool? = nil,
            fields: String? = nil,
            includeFields: Bool? = nil,
            userId: String? = nil,
            clientId: String? = nil,
            type: Auth0Contracts2.DeviceCredentials.Request.ListQuery.TypeValue? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.includeTotals = includeTotals
            self.fields = fields
            self.includeFields = includeFields
            self.userId = userId
            self.clientId = clientId
            self.type = type
        }
    }
}

extension Auth0Contracts2.DeviceCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deviceName: String
        public let type: Auth0Contracts2.DeviceCredentials.Request.Create.TypeValue
        public var value: String
        public var deviceId: String
        public var clientId: String?
        @Rest
        public var additional: [String: JSON]

        public init(deviceName: String, value: String, deviceId: String, clientId: String? = nil, additional: [String: JSON] = [:]) {
            self.deviceName = deviceName
            self.value = value
            self.deviceId = deviceId
            self.clientId = clientId
            self.additional = additional
            self.type = .publicKey
        }

        private init(deviceName: String, type: Auth0Contracts2.DeviceCredentials.Request.Create.TypeValue, value: String, deviceId: String, clientId: String?, additional: [String: JSON]) {
            self.deviceName = deviceName
            self.type = type
            self.value = value
            self.deviceId = deviceId
            self.clientId = clientId
            self.additional = additional
        }
    }
}

extension Auth0Contracts2.DeviceCredentials.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension Auth0Contracts2.DeviceCredentials.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case publicKey = "public_key"
        case refreshToken = "refresh_token"
        case rotatingRefreshToken = "rotating_refresh_token"
    }
}

extension Auth0Contracts2.DeviceCredentials.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension Auth0Contracts2.DeviceCredentials.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case publicKey = "public_key"
    }
}
