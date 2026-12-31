public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAddons: Hashable, Sendable, JSON.Coded {
        public var aws: Auth0.ClientAddonAWS?
        public var azureBlob: Auth0.ClientAddonAzureBlob?
        public var azureSb: Auth0.ClientAddonAzureSB?
        public var rms: Auth0.ClientAddonRMS?
        public var mscrm: Auth0.ClientAddonMSCRM?
        public var slack: Auth0.ClientAddonSlack?
        public var sentry: Auth0.ClientAddonSentry?
        public var box: JSON?
        public var cloudbees: JSON?
        public var concur: JSON?
        public var dropbox: JSON?
        public var echosign: Auth0.ClientAddonEchoSign?
        public var egnyte: Auth0.ClientAddonEgnyte?
        public var firebase: Auth0.ClientAddonFirebase?
        public var newrelic: Auth0.ClientAddonNewRelic?
        public var office365: Auth0.ClientAddonOffice365?
        public var salesforce: Auth0.ClientAddonSalesforce?
        public var salesforceApi: Auth0.ClientAddonSalesforceAPI?
        public var salesforceSandboxApi: Auth0.ClientAddonSalesforceSandboxAPI?
        public var samlp: Auth0.ClientAddonSAML?
        public var layer: Auth0.ClientAddonLayer?
        public var sapApi: Auth0.ClientAddonSAPAPI?
        public var sharepoint: Auth0.ClientAddonSharePoint?
        public var springcm: Auth0.ClientAddonSpringCM?
        public var wams: Auth0.ClientAddonWAMS?
        public var wsfed: JSON?
        public var zendesk: Auth0.ClientAddonZendesk?
        public var zoom: Auth0.ClientAddonZoom?
        public var ssoIntegration: Auth0.ClientAddonSSOIntegration?
        public var oag: JSON?

        @inline(never)
        public init(
            aws: Auth0.ClientAddonAWS? = nil,
            azureBlob: Auth0.ClientAddonAzureBlob? = nil,
            azureSb: Auth0.ClientAddonAzureSB? = nil,
            rms: Auth0.ClientAddonRMS? = nil,
            mscrm: Auth0.ClientAddonMSCRM? = nil,
            slack: Auth0.ClientAddonSlack? = nil,
            sentry: Auth0.ClientAddonSentry? = nil,
            box: JSON? = nil,
            cloudbees: JSON? = nil,
            concur: JSON? = nil,
            dropbox: JSON? = nil,
            echosign: Auth0.ClientAddonEchoSign? = nil,
            egnyte: Auth0.ClientAddonEgnyte? = nil,
            firebase: Auth0.ClientAddonFirebase? = nil,
            newrelic: Auth0.ClientAddonNewRelic? = nil,
            office365: Auth0.ClientAddonOffice365? = nil,
            salesforce: Auth0.ClientAddonSalesforce? = nil,
            salesforceApi: Auth0.ClientAddonSalesforceAPI? = nil,
            salesforceSandboxApi: Auth0.ClientAddonSalesforceSandboxAPI? = nil,
            samlp: Auth0.ClientAddonSAML? = nil,
            layer: Auth0.ClientAddonLayer? = nil,
            sapApi: Auth0.ClientAddonSAPAPI? = nil,
            sharepoint: Auth0.ClientAddonSharePoint? = nil,
            springcm: Auth0.ClientAddonSpringCM? = nil,
            wams: Auth0.ClientAddonWAMS? = nil,
            wsfed: JSON? = nil,
            zendesk: Auth0.ClientAddonZendesk? = nil,
            zoom: Auth0.ClientAddonZoom? = nil,
            ssoIntegration: Auth0.ClientAddonSSOIntegration? = nil,
            oag: JSON? = nil
        ) {
            self.aws = aws
            self.azureBlob = azureBlob
            self.azureSb = azureSb
            self.rms = rms
            self.mscrm = mscrm
            self.slack = slack
            self.sentry = sentry
            self.box = box
            self.cloudbees = cloudbees
            self.concur = concur
            self.dropbox = dropbox
            self.echosign = echosign
            self.egnyte = egnyte
            self.firebase = firebase
            self.newrelic = newrelic
            self.office365 = office365
            self.salesforce = salesforce
            self.salesforceApi = salesforceApi
            self.salesforceSandboxApi = salesforceSandboxApi
            self.samlp = samlp
            self.layer = layer
            self.sapApi = sapApi
            self.sharepoint = sharepoint
            self.springcm = springcm
            self.wams = wams
            self.wsfed = wsfed
            self.zendesk = zendesk
            self.zoom = zoom
            self.ssoIntegration = ssoIntegration
            self.oag = oag
        }
    }
}
