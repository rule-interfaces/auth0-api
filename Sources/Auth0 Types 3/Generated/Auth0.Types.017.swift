public import Auth0_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Auth0 {
    public enum EmailProviderCredentialsSchema: Hashable, Sendable, JSON.Coded {
        indirect case object(Auth0.EmailProviderCredentialsSchema.Object)
        indirect case accessKeyId(Auth0.EmailProviderCredentialsSchema.AccessKeyId)
        indirect case smtpHost(Auth0.EmailProviderCredentialsSchema.SmtpHost)
        indirect case object2(Auth0.EmailProviderCredentialsSchema.Object2)
        indirect case domain(Auth0.EmailProviderCredentialsSchema.Domain)
        indirect case connectionString(Auth0.EmailProviderCredentialsSchema.ConnectionString)
        indirect case tenantId(Auth0.EmailProviderCredentialsSchema.TenantId)
        indirect case extensibilityEmailProviderCredentials(JSON)
        case other(JSON)
    }
}

extension Auth0.EmailProviderCredentialsSchema {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["api_key"]) { return .object(try Auth0.EmailProviderCredentialsSchema.Object.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .accessKeyId(try Auth0.EmailProviderCredentialsSchema.AccessKeyId.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .smtpHost(try Auth0.EmailProviderCredentialsSchema.SmtpHost.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object2(try Auth0.EmailProviderCredentialsSchema.Object2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .domain(try Auth0.EmailProviderCredentialsSchema.Domain.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .connectionString(try Auth0.EmailProviderCredentialsSchema.ConnectionString.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tenantId(try Auth0.EmailProviderCredentialsSchema.TenantId.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .extensibilityEmailProviderCredentials(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Auth0.EmailProviderCredentialsSchema.Object.coder.json(value)
                case .accessKeyId(let value): try Auth0.EmailProviderCredentialsSchema.AccessKeyId.coder.json(value)
                case .smtpHost(let value): try Auth0.EmailProviderCredentialsSchema.SmtpHost.coder.json(value)
                case .object2(let value): try Auth0.EmailProviderCredentialsSchema.Object2.coder.json(value)
                case .domain(let value): try Auth0.EmailProviderCredentialsSchema.Domain.coder.json(value)
                case .connectionString(let value): try Auth0.EmailProviderCredentialsSchema.ConnectionString.coder.json(value)
                case .tenantId(let value): try Auth0.EmailProviderCredentialsSchema.TenantId.coder.json(value)
                case .extensibilityEmailProviderCredentials(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0.EmailProviderCredentialsSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var apiKey: String

        public init(apiKey: String) {
            self.apiKey = apiKey
        }
    }
}

extension Auth0.EmailProviderCredentialsSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessKeyId: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        public var region: String?

        public init(accessKeyId: String? = nil, secretAccessKey: String? = nil, region: String? = nil) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.region = region
        }
    }
}

extension Auth0.EmailProviderCredentialsSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmtpHost: Hashable, Sendable, JSON.Coded {
        public var smtpHost: Auth0.EmailSMTPHost?
        public var smtpPort: Int64?
        public var smtpUser: String?
        public var smtpPass: String?

        public init(smtpHost: Auth0.EmailSMTPHost? = nil, smtpPort: Int64? = nil, smtpUser: String? = nil, smtpPass: String? = nil) {
            self.smtpHost = smtpHost
            self.smtpPort = smtpPort
            self.smtpUser = smtpUser
            self.smtpPass = smtpPass
        }
    }
}

extension Auth0.EmailProviderCredentialsSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var apiKey: String?
        public var region: JSON?

        public init(apiKey: String? = nil, region: JSON? = nil) {
            self.apiKey = apiKey
            self.region = region
        }
    }
}

extension Auth0.EmailProviderCredentialsSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public var apiKey: String?
        public var domain: String?
        public var region: JSON?

        public init(apiKey: String? = nil, domain: String? = nil, region: JSON? = nil) {
            self.apiKey = apiKey
            self.domain = domain
            self.region = region
        }
    }
}

extension Auth0.EmailProviderCredentialsSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("connectionString")
        public var connectionString: String?

        public init(connectionString: String? = nil) {
            self.connectionString = connectionString
        }
    }
}

extension Auth0.EmailProviderCredentialsSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantId: Hashable, Sendable, JSON.Coded {
        @Named("tenantId")
        public var tenantId: String?
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: String?

        public init(tenantId: String? = nil, clientId: String? = nil, clientSecret: String? = nil) {
            self.tenantId = tenantId
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}
