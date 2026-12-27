public import JSON

extension Auth0 {
    public enum AculContextConfigurationItem: Hashable, Sendable, JSON.Coded {
        indirect case choice(Auth0.AculContextConfigurationItem.Choice)
        indirect case text(String)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        indirect case text6(String)
        case other(JSON)
    }
}

extension Auth0.AculContextConfigurationItem.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "branding.settings": .brandingSettings
            case "branding.themes.default": .brandingThemesDefault
            case "country_codes": .countryCodes
            case "client.logo_uri": .clientLogoUri
            case "client.description": .clientDescription
            case "organization.display_name": .organizationDisplayName
            case "organization.branding": .organizationBranding
            case "screen.texts": .screenTexts
            case "tenant.name": .tenantName
            case "tenant.friendly_name": .tenantFriendlyName
            case "tenant.logo_url": .tenantLogoUrl
            case "tenant.enabled_locales": .tenantEnabledLocales
            case "untrusted_data.submitted_form_data": .untrustedDataSubmittedFormData
            case "untrusted_data.authorization_params.login_hint": .untrustedDataAuthorizationParamsLoginHint
            case "untrusted_data.authorization_params.screen_hint": .untrustedDataAuthorizationParamsScreenHint
            case "untrusted_data.authorization_params.ui_locales": .untrustedDataAuthorizationParamsUiLocales
            case "user.organizations": .userOrganizations
            case "transaction.custom_domain.domain": .transactionCustomDomainDomain
            case "experiment": .experiment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .brandingSettings: "branding.settings"
        case .brandingThemesDefault: "branding.themes.default"
        case .countryCodes: "country_codes"
        case .clientLogoUri: "client.logo_uri"
        case .clientDescription: "client.description"
        case .organizationDisplayName: "organization.display_name"
        case .organizationBranding: "organization.branding"
        case .screenTexts: "screen.texts"
        case .tenantName: "tenant.name"
        case .tenantFriendlyName: "tenant.friendly_name"
        case .tenantLogoUrl: "tenant.logo_url"
        case .tenantEnabledLocales: "tenant.enabled_locales"
        case .untrustedDataSubmittedFormData: "untrusted_data.submitted_form_data"
        case .untrustedDataAuthorizationParamsLoginHint: "untrusted_data.authorization_params.login_hint"
        case .untrustedDataAuthorizationParamsScreenHint: "untrusted_data.authorization_params.screen_hint"
        case .untrustedDataAuthorizationParamsUiLocales: "untrusted_data.authorization_params.ui_locales"
        case .userOrganizations: "user.organizations"
        case .transactionCustomDomainDomain: "transaction.custom_domain.domain"
        case .experiment: "experiment"
        case .other(let value): value
        }
    }
}

extension Auth0.AculContextConfigurationItem {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("branding.settings"),
                        .string("branding.themes.default"),
                        .string("country_codes"),
                        .string("client.logo_uri"),
                        .string("client.description"),
                        .string("organization.display_name"),
                        .string("organization.branding"),
                        .string("screen.texts"),
                        .string("tenant.name"),
                        .string("tenant.friendly_name"),
                        .string("tenant.logo_url"),
                        .string("tenant.enabled_locales"),
                        .string("untrusted_data.submitted_form_data"),
                        .string("untrusted_data.authorization_params.login_hint"),
                        .string("untrusted_data.authorization_params.screen_hint"),
                        .string("untrusted_data.authorization_params.ui_locales"),
                        .string("user.organizations"),
                        .string("transaction.custom_domain.domain"),
                        .string("experiment"),
                    ].contains(json)
                {
                    return .choice(try Auth0.AculContextConfigurationItem.Choice.coder.parse(json: json))
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text5(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text6(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Auth0.AculContextConfigurationItem.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .text6(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0.AculContextConfigurationItem {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brandingSettings
        case brandingThemesDefault
        case countryCodes
        case clientLogoUri
        case clientDescription
        case organizationDisplayName
        case organizationBranding
        case screenTexts
        case tenantName
        case tenantFriendlyName
        case tenantLogoUrl
        case tenantEnabledLocales
        case untrustedDataSubmittedFormData
        case untrustedDataAuthorizationParamsLoginHint
        case untrustedDataAuthorizationParamsScreenHint
        case untrustedDataAuthorizationParamsUiLocales
        case userOrganizations
        case transactionCustomDomainDomain
        case experiment
        case other(String)
    }
}
