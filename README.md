# auth0-api

An unofficial interface for the Auth0 API. Not affiliated with Auth0.

Auth0's Management API as Swift contracts and types. Independent of Auth0.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/auth0-api", branch: "main")`
- `.product(name: "Auth0", package: "auth0-api")`
- `.product(name: "Auth0 HTTP Client", package: "auth0-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Auth0 Test Support", package: "auth0-api")`

## Products

- `Auth0` (library)
- `Auth0 HTTP Client` (library)
- `Auth0 Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `Auth0Contracts1.Actions.Actions`

- `list(_:)`: `GET /api/v2/actions/actions`
- `create(_:)`: `POST /api/v2/actions/actions`
- `get(id:)`: `GET /api/v2/actions/actions/{id}`
- `update(id:_:)`: `PATCH /api/v2/actions/actions/{id}`
- `delete(id:_:)`: `DELETE /api/v2/actions/actions/{id}`
- `deploy(id:)`: `POST /api/v2/actions/actions/{id}/deploy`
- `test(id:_:)`: `POST /api/v2/actions/actions/{id}/test`

### `Auth0Contracts1.Actions.Actions.Versions`

- `list(actionId:_:)`: `GET /api/v2/actions/actions/{actionId}/versions`
- `get(actionId:id:)`: `GET /api/v2/actions/actions/{actionId}/versions/{id}`
- `deploy(actionId:id:_:)`: `POST /api/v2/actions/actions/{actionId}/versions/{id}/deploy`

### `Auth0Contracts1.Actions.Executions`

- `get(id:)`: `GET /api/v2/actions/executions/{id}`

### `Auth0Contracts1.Actions.Modules`

- `list(_:)`: `GET /api/v2/actions/modules`
- `create(_:)`: `POST /api/v2/actions/modules`
- `get(id:)`: `GET /api/v2/actions/modules/{id}`
- `update(id:_:)`: `PATCH /api/v2/actions/modules/{id}`
- `delete(id:)`: `DELETE /api/v2/actions/modules/{id}`
- `rollback(id:_:)`: `POST /api/v2/actions/modules/{id}/rollback`

### `Auth0Contracts1.Actions.Modules.Actions`

- `get(id:_:)`: `GET /api/v2/actions/modules/{id}/actions`

### `Auth0Contracts1.Actions.Modules.Versions`

- `list(id:_:)`: `GET /api/v2/actions/modules/{id}/versions`
- `create(id:)`: `POST /api/v2/actions/modules/{id}/versions`
- `get(id:versionId:)`: `GET /api/v2/actions/modules/{id}/versions/{versionId}`

### `Auth0Contracts1.Actions.Triggers`

- `list()`: `GET /api/v2/actions/triggers`

### `Auth0Contracts1.Actions.Triggers.Bindings`

- `list(triggerId:_:)`: `GET /api/v2/actions/triggers/{triggerId}/bindings`
- `update(triggerId:_:)`: `PATCH /api/v2/actions/triggers/{triggerId}/bindings`

### `Auth0Contracts1.Agents`

- `list(_:)`: `GET /api/v2/agents`
- `create(_:)`: `POST /api/v2/agents`
- `get(id:)`: `GET /api/v2/agents/{id}`
- `update(id:_:)`: `PATCH /api/v2/agents/{id}`
- `delete(id:)`: `DELETE /api/v2/agents/{id}`

### `Auth0Contracts1.Anomaly.Blocks.Ips`

- `get(id:)`: `GET /api/v2/anomaly/blocks/ips/{id}`
- `delete(id:)`: `DELETE /api/v2/anomaly/blocks/ips/{id}`

### `Auth0Contracts1.AttackProtection.BotDetection`

- `get()`: `GET /api/v2/attack-protection/bot-detection`
- `update(_:)`: `PATCH /api/v2/attack-protection/bot-detection`

### `Auth0Contracts1.AttackProtection.BreachedPasswordDetection`

- `get()`: `GET /api/v2/attack-protection/breached-password-detection`
- `update(_:)`: `PATCH /api/v2/attack-protection/breached-password-detection`

### `Auth0Contracts1.AttackProtection.BruteForceProtection`

- `get()`: `GET /api/v2/attack-protection/brute-force-protection`
- `update(_:)`: `PATCH /api/v2/attack-protection/brute-force-protection`

### `Auth0Contracts1.AttackProtection.Captcha`

- `get()`: `GET /api/v2/attack-protection/captcha`
- `update(_:)`: `PATCH /api/v2/attack-protection/captcha`

### `Auth0Contracts1.AttackProtection.Captcha.Policies`

- `list()`: `GET /api/v2/attack-protection/captcha/policies`
- `create(_:)`: `POST /api/v2/attack-protection/captcha/policies`

### `Auth0Contracts1.AttackProtection.PhoneProviderProtection`

- `get()`: `GET /api/v2/attack-protection/phone-provider-protection`
- `update(_:)`: `PATCH /api/v2/attack-protection/phone-provider-protection`

### `Auth0Contracts1.AttackProtection.SuspiciousIpThrottling`

- `get()`: `GET /api/v2/attack-protection/suspicious-ip-throttling`
- `update(_:)`: `PATCH /api/v2/attack-protection/suspicious-ip-throttling`

### `Auth0Contracts1.Branding`

- `get()`: `GET /api/v2/branding`
- `update(_:)`: `PATCH /api/v2/branding`

### `Auth0Contracts1.Branding.Phone.Providers`

- `list(_:)`: `GET /api/v2/branding/phone/providers`
- `create(_:)`: `POST /api/v2/branding/phone/providers`
- `get(id:)`: `GET /api/v2/branding/phone/providers/{id}`
- `update(id:_:)`: `PATCH /api/v2/branding/phone/providers/{id}`
- `delete(id:)`: `DELETE /api/v2/branding/phone/providers/{id}`
- `try(id:_:)`: `POST /api/v2/branding/phone/providers/{id}/try`

### `Auth0Contracts1.Branding.Phone.Templates`

- `list(_:)`: `GET /api/v2/branding/phone/templates`
- `create(_:)`: `POST /api/v2/branding/phone/templates`
- `get(id:)`: `GET /api/v2/branding/phone/templates/{id}`
- `update(id:_:)`: `PATCH /api/v2/branding/phone/templates/{id}`
- `delete(id:)`: `DELETE /api/v2/branding/phone/templates/{id}`
- `try(id:_:_:)`: `POST /api/v2/branding/phone/templates/{id}/try`

### `Auth0Contracts1.Branding.Phone.Templates.Reset`

- `callAsFunction(id:_:)`: `PATCH /api/v2/branding/phone/templates/{id}/reset`

### `Auth0Contracts1.Branding.Templates.UniversalLogin`

- `get()`: `GET /api/v2/branding/templates/universal-login`
- `replace(_:)`: `PUT /api/v2/branding/templates/universal-login`
- `delete()`: `DELETE /api/v2/branding/templates/universal-login`

### `Auth0Contracts1.Branding.Themes`

- `create(_:)`: `POST /api/v2/branding/themes`
- `get(themeId:)`: `GET /api/v2/branding/themes/{themeId}`
- `update(themeId:_:)`: `PATCH /api/v2/branding/themes/{themeId}`
- `delete(themeId:)`: `DELETE /api/v2/branding/themes/{themeId}`

### `Auth0Contracts1.Branding.Themes.Default`

- `get()`: `GET /api/v2/branding/themes/default`

### `Auth0Contracts1.ClientGrants`

- `list(_:)`: `GET /api/v2/client-grants`
- `create(_:)`: `POST /api/v2/client-grants`
- `get(id:)`: `GET /api/v2/client-grants/{id}`
- `update(id:_:)`: `PATCH /api/v2/client-grants/{id}`
- `delete(id:)`: `DELETE /api/v2/client-grants/{id}`

### `Auth0Contracts1.ClientGrants.Organizations`

- `list(id:_:)`: `GET /api/v2/client-grants/{id}/organizations`

### `Auth0Contracts1.ClientGrants.Search`

- `get(_:)`: `GET /api/v2/client-grants/search`

### `Auth0Contracts1.Clients`

- `list(_:)`: `GET /api/v2/clients`
- `create(_:)`: `POST /api/v2/clients`
- `get(id:_:)`: `GET /api/v2/clients/{id}`
- `update(id:_:)`: `PATCH /api/v2/clients/{id}`
- `delete(id:)`: `DELETE /api/v2/clients/{id}`
- `rotateSecret(id:)`: `POST /api/v2/clients/{id}/rotate-secret`

### `Auth0Contracts1.Clients.Cimd.Preview`

- `callAsFunction(_:)`: `POST /api/v2/clients/cimd/preview`

### `Auth0Contracts1.Clients.Cimd.Register`

- `callAsFunction(_:)`: `POST /api/v2/clients/cimd/register`

### `Auth0Contracts1.Clients.Connections`

- `get(id:_:)`: `GET /api/v2/clients/{id}/connections`

### `Auth0Contracts1.Clients.Credentials`

- `list(clientId:)`: `GET /api/v2/clients/{clientId}/credentials`
- `create(clientId:_:)`: `POST /api/v2/clients/{clientId}/credentials`
- `get(clientId:credentialId:)`: `GET /api/v2/clients/{clientId}/credentials/{credentialId}`
- `update(clientId:credentialId:_:)`: `PATCH /api/v2/clients/{clientId}/credentials/{credentialId}`
- `delete(clientId:credentialId:)`: `DELETE /api/v2/clients/{clientId}/credentials/{credentialId}`

### `Auth0Contracts1.Clients.Search`

- `get(_:)`: `GET /api/v2/clients/search`

### `Auth0Contracts1.ConnectionProfiles`

- `list(_:)`: `GET /api/v2/connection-profiles`
- `create(_:)`: `POST /api/v2/connection-profiles`
- `get(id:)`: `GET /api/v2/connection-profiles/{id}`
- `update(id:_:)`: `PATCH /api/v2/connection-profiles/{id}`
- `delete(id:)`: `DELETE /api/v2/connection-profiles/{id}`

### `Auth0Contracts1.ConnectionProfiles.Templates`

- `get()`: `GET /api/v2/connection-profiles/templates`
- `get(id:)`: `GET /api/v2/connection-profiles/templates/{id}`

### `Auth0Contracts1.Connections`

- `list(_:)`: `GET /api/v2/connections`
- `create(_:)`: `POST /api/v2/connections`
- `get(id:_:)`: `GET /api/v2/connections/{id}`
- `update(id:_:)`: `PATCH /api/v2/connections/{id}`
- `delete(id:)`: `DELETE /api/v2/connections/{id}`

### `Auth0Contracts1.Connections.Clients`

- `get(id:_:)`: `GET /api/v2/connections/{id}/clients`
- `update(id:_:)`: `PATCH /api/v2/connections/{id}/clients`

### `Auth0Contracts1.Connections.DirectoryProvisioning`

- `get(id:)`: `GET /api/v2/connections/{id}/directory-provisioning`
- `create(id:_:)`: `POST /api/v2/connections/{id}/directory-provisioning`
- `update(id:_:)`: `PATCH /api/v2/connections/{id}/directory-provisioning`
- `delete(id:)`: `DELETE /api/v2/connections/{id}/directory-provisioning`

### `Auth0Contracts1.Connections.DirectoryProvisioning.DefaultMapping`

- `get(id:)`: `GET /api/v2/connections/{id}/directory-provisioning/default-mapping`

### `Auth0Contracts1.Connections.DirectoryProvisioning.Synchronizations`

- `create(id:)`: `POST /api/v2/connections/{id}/directory-provisioning/synchronizations`

### `Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups`

- `get(id:_:)`: `GET /api/v2/connections/{id}/directory-provisioning/synchronized-groups`
- `create(id:_:)`: `POST /api/v2/connections/{id}/directory-provisioning/synchronized-groups`
- `replace(id:_:)`: `PUT /api/v2/connections/{id}/directory-provisioning/synchronized-groups`
- `delete(id:_:)`: `DELETE /api/v2/connections/{id}/directory-provisioning/synchronized-groups`

### `Auth0Contracts1.Connections.Keys`

- `list(id:)`: `GET /api/v2/connections/{id}/keys`
- `create(id:_:)`: `POST /api/v2/connections/{id}/keys`

### `Auth0Contracts1.Connections.Keys.Rotate`

- `callAsFunction(id:_:)`: `POST /api/v2/connections/{id}/keys/rotate`

### `Auth0Contracts1.Connections.ScimConfiguration`

- `get(id:)`: `GET /api/v2/connections/{id}/scim-configuration`
- `create(id:_:)`: `POST /api/v2/connections/{id}/scim-configuration`
- `update(id:_:)`: `PATCH /api/v2/connections/{id}/scim-configuration`
- `delete(id:)`: `DELETE /api/v2/connections/{id}/scim-configuration`

### `Auth0Contracts1.Connections.ScimConfiguration.DefaultMapping`

- `get(id:)`: `GET /api/v2/connections/{id}/scim-configuration/default-mapping`

### `Auth0Contracts1.Connections.ScimConfiguration.Tokens`

- `list(id:)`: `GET /api/v2/connections/{id}/scim-configuration/tokens`
- `create(id:_:)`: `POST /api/v2/connections/{id}/scim-configuration/tokens`
- `delete(id:tokenId:)`: `DELETE /api/v2/connections/{id}/scim-configuration/tokens/{tokenId}`

### `Auth0Contracts1.Connections.Status`

- `get(id:)`: `GET /api/v2/connections/{id}/status`

### `Auth0Contracts1.Connections.Users`

- `delete(id:_:)`: `DELETE /api/v2/connections/{id}/users`

### `Auth0Contracts2.ConnectionsDirectoryProvisionings`

- `list(_:)`: `GET /api/v2/connections-directory-provisionings`

### `Auth0Contracts2.ConnectionsScimConfigurations`

- `list(_:)`: `GET /api/v2/connections-scim-configurations`

### `Auth0Contracts2.CustomDomains`

- `list(_:)`: `GET /api/v2/custom-domains`
- `create(_:)`: `POST /api/v2/custom-domains`
- `get(id:)`: `GET /api/v2/custom-domains/{id}`
- `update(id:_:)`: `PATCH /api/v2/custom-domains/{id}`
- `delete(id:)`: `DELETE /api/v2/custom-domains/{id}`
- `test(id:)`: `POST /api/v2/custom-domains/{id}/test`
- `verify(id:)`: `POST /api/v2/custom-domains/{id}/verify`

### `Auth0Contracts2.CustomDomains.Default`

- `get()`: `GET /api/v2/custom-domains/default`
- `update(_:)`: `PATCH /api/v2/custom-domains/default`

### `Auth0Contracts2.DeviceCredentials`

- `list(_:)`: `GET /api/v2/device-credentials`
- `create(_:)`: `POST /api/v2/device-credentials`
- `delete(id:)`: `DELETE /api/v2/device-credentials/{id}`

### `Auth0Contracts2.EmailTemplates`

- `create(_:)`: `POST /api/v2/email-templates`
- `get(templateName:)`: `GET /api/v2/email-templates/{templateName}`
- `replace(templateName:_:)`: `PUT /api/v2/email-templates/{templateName}`
- `update(templateName:_:)`: `PATCH /api/v2/email-templates/{templateName}`

### `Auth0Contracts2.Emails.Provider`

- `get(_:)`: `GET /api/v2/emails/provider`
- `create(_:)`: `POST /api/v2/emails/provider`
- `update(_:)`: `PATCH /api/v2/emails/provider`
- `delete()`: `DELETE /api/v2/emails/provider`

### `Auth0Contracts2.EventStreams`

- `list(_:)`: `GET /api/v2/event-streams`
- `create(_:)`: `POST /api/v2/event-streams`
- `get(id:)`: `GET /api/v2/event-streams/{id}`
- `update(id:_:)`: `PATCH /api/v2/event-streams/{id}`
- `delete(id:)`: `DELETE /api/v2/event-streams/{id}`
- `test(id:_:)`: `POST /api/v2/event-streams/{id}/test`

### `Auth0Contracts2.EventStreams.Deliveries`

- `list(id:_:)`: `GET /api/v2/event-streams/{id}/deliveries`
- `get(id:eventId:)`: `GET /api/v2/event-streams/{id}/deliveries/{eventId}`

### `Auth0Contracts2.EventStreams.Redeliver`

- `callAsFunction(id:_:)`: `POST /api/v2/event-streams/{id}/redeliver`
- `update(id:eventId:)`: `POST /api/v2/event-streams/{id}/redeliver/{eventId}`

### `Auth0Contracts2.Events`

- `get(_:)`: `GET /api/v2/events`

### `Auth0Contracts2.Experimentation.Experiments`

- `list(_:)`: `GET /api/v2/experimentation/experiments`
- `create(_:)`: `POST /api/v2/experimentation/experiments`
- `get(id:)`: `GET /api/v2/experimentation/experiments/{id}`
- `update(id:_:)`: `PATCH /api/v2/experimentation/experiments/{id}`
- `delete(id:)`: `DELETE /api/v2/experimentation/experiments/{id}`
- `advanceRamp(id:_:)`: `POST /api/v2/experimentation/experiments/{id}/advance-ramp`
- `validate(id:)`: `POST /api/v2/experimentation/experiments/{id}/validate`

### `Auth0Contracts2.Experimentation.FeatureFlags`

- `list(_:)`: `GET /api/v2/experimentation/feature-flags`
- `create(_:)`: `POST /api/v2/experimentation/feature-flags`
- `get(id:)`: `GET /api/v2/experimentation/feature-flags/{id}`
- `update(id:_:)`: `PATCH /api/v2/experimentation/feature-flags/{id}`
- `delete(id:)`: `DELETE /api/v2/experimentation/feature-flags/{id}`

### `Auth0Contracts2.Experimentation.FeatureFlags.Variations`

- `list(id:)`: `GET /api/v2/experimentation/feature-flags/{id}/variations`
- `create(id:_:)`: `POST /api/v2/experimentation/feature-flags/{id}/variations`
- `get(id:vid:)`: `GET /api/v2/experimentation/feature-flags/{id}/variations/{vid}`
- `update(id:vid:_:)`: `PATCH /api/v2/experimentation/feature-flags/{id}/variations/{vid}`
- `delete(id:vid:)`: `DELETE /api/v2/experimentation/feature-flags/{id}/variations/{vid}`

### `Auth0Contracts2.Experimentation.Segments`

- `list(_:)`: `GET /api/v2/experimentation/segments`
- `create(_:)`: `POST /api/v2/experimentation/segments`
- `get(id:)`: `GET /api/v2/experimentation/segments/{id}`
- `update(id:_:)`: `PATCH /api/v2/experimentation/segments/{id}`
- `delete(id:)`: `DELETE /api/v2/experimentation/segments/{id}`

### `Auth0Contracts2.Flows`

- `list(_:)`: `GET /api/v2/flows`
- `create(_:)`: `POST /api/v2/flows`
- `get(id:_:)`: `GET /api/v2/flows/{id}`
- `update(id:_:)`: `PATCH /api/v2/flows/{id}`
- `delete(id:)`: `DELETE /api/v2/flows/{id}`

### `Auth0Contracts2.Flows.Executions`

- `list(flowId:_:)`: `GET /api/v2/flows/{flowId}/executions`
- `get(flowId:executionId:_:)`: `GET /api/v2/flows/{flowId}/executions/{executionId}`
- `delete(flowId:executionId:)`: `DELETE /api/v2/flows/{flowId}/executions/{executionId}`

### `Auth0Contracts2.Flows.Vault.Connections`

- `list(_:)`: `GET /api/v2/flows/vault/connections`
- `create(_:)`: `POST /api/v2/flows/vault/connections`
- `get(id:)`: `GET /api/v2/flows/vault/connections/{id}`
- `update(id:_:)`: `PATCH /api/v2/flows/vault/connections/{id}`
- `delete(id:)`: `DELETE /api/v2/flows/vault/connections/{id}`

### `Auth0Contracts2.Forms`

- `list(_:)`: `GET /api/v2/forms`
- `create(_:)`: `POST /api/v2/forms`
- `get(id:_:)`: `GET /api/v2/forms/{id}`
- `update(id:_:)`: `PATCH /api/v2/forms/{id}`
- `delete(id:)`: `DELETE /api/v2/forms/{id}`

### `Auth0Contracts2.Grants`

- `list(_:)`: `GET /api/v2/grants`
- `delete(_:)`: `DELETE /api/v2/grants`
- `delete(id:)`: `DELETE /api/v2/grants/{id}`

### `Auth0Contracts2.Groups`

- `list(_:)`: `GET /api/v2/groups`
- `get(id:)`: `GET /api/v2/groups/{id}`
- `delete(id:)`: `DELETE /api/v2/groups/{id}`

### `Auth0Contracts2.Groups.Members`

- `get(id:_:)`: `GET /api/v2/groups/{id}/members`

### `Auth0Contracts2.Groups.Roles`

- `list(id:_:)`: `GET /api/v2/groups/{id}/roles`
- `create(id:_:)`: `POST /api/v2/groups/{id}/roles`
- `delete(id:_:)`: `DELETE /api/v2/groups/{id}/roles`

### `Auth0Contracts2.Guardian.Enrollments`

- `get(id:)`: `GET /api/v2/guardian/enrollments/{id}`
- `delete(id:)`: `DELETE /api/v2/guardian/enrollments/{id}`

### `Auth0Contracts2.Guardian.Enrollments.Ticket`

- `create(_:_:)`: `POST /api/v2/guardian/enrollments/ticket`

### `Auth0Contracts2.Guardian.Factors`

- `list()`: `GET /api/v2/guardian/factors`
- `replace(name:_:)`: `PUT /api/v2/guardian/factors/{name}`

### `Auth0Contracts2.Guardian.Factors.Duo.Settings`

- `get()`: `GET /api/v2/guardian/factors/duo/settings`
- `replace(_:)`: `PUT /api/v2/guardian/factors/duo/settings`
- `update(_:)`: `PATCH /api/v2/guardian/factors/duo/settings`

### `Auth0Contracts2.Guardian.Factors.Email.Settings`

- `get()`: `GET /api/v2/guardian/factors/email/settings`
- `replace(_:)`: `PUT /api/v2/guardian/factors/email/settings`

### `Auth0Contracts2.Guardian.Factors.Phone.MessageTypes`

- `get()`: `GET /api/v2/guardian/factors/phone/message-types`
- `replace(_:)`: `PUT /api/v2/guardian/factors/phone/message-types`

### `Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio`

- `get()`: `GET /api/v2/guardian/factors/phone/providers/twilio`
- `replace(_:)`: `PUT /api/v2/guardian/factors/phone/providers/twilio`

### `Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider`

- `get()`: `GET /api/v2/guardian/factors/phone/selected-provider`
- `replace(_:)`: `PUT /api/v2/guardian/factors/phone/selected-provider`

### `Auth0Contracts2.Guardian.Factors.Phone.Settings`

- `get()`: `GET /api/v2/guardian/factors/phone/settings`
- `replace(_:)`: `PUT /api/v2/guardian/factors/phone/settings`

### `Auth0Contracts2.Guardian.Factors.Phone.Templates`

- `get()`: `GET /api/v2/guardian/factors/phone/templates`
- `replace(_:)`: `PUT /api/v2/guardian/factors/phone/templates`

### `Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns`

- `get()`: `GET /api/v2/guardian/factors/push-notification/providers/apns`
- `replace(_:)`: `PUT /api/v2/guardian/factors/push-notification/providers/apns`
- `update(_:)`: `PATCH /api/v2/guardian/factors/push-notification/providers/apns`

### `Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm`

- `replace(_:)`: `PUT /api/v2/guardian/factors/push-notification/providers/fcm`
- `update(_:)`: `PATCH /api/v2/guardian/factors/push-notification/providers/fcm`

### `Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcmv1`

- `replace(_:)`: `PUT /api/v2/guardian/factors/push-notification/providers/fcmv1`
- `update(_:)`: `PATCH /api/v2/guardian/factors/push-notification/providers/fcmv1`

### `Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns`

- `get()`: `GET /api/v2/guardian/factors/push-notification/providers/sns`
- `replace(_:)`: `PUT /api/v2/guardian/factors/push-notification/providers/sns`
- `update(_:)`: `PATCH /api/v2/guardian/factors/push-notification/providers/sns`

### `Auth0Contracts2.Guardian.Factors.PushNotification.SelectedProvider`

- `get()`: `GET /api/v2/guardian/factors/push-notification/selected-provider`
- `replace(_:)`: `PUT /api/v2/guardian/factors/push-notification/selected-provider`

### `Auth0Contracts2.Guardian.Factors.Sms.Providers.Twilio`

- `get()`: `GET /api/v2/guardian/factors/sms/providers/twilio`
- `replace(_:)`: `PUT /api/v2/guardian/factors/sms/providers/twilio`

### `Auth0Contracts2.Guardian.Factors.Sms.SelectedProvider`

- `get()`: `GET /api/v2/guardian/factors/sms/selected-provider`
- `replace(_:)`: `PUT /api/v2/guardian/factors/sms/selected-provider`

### `Auth0Contracts2.Guardian.Factors.Sms.Templates`

- `get()`: `GET /api/v2/guardian/factors/sms/templates`
- `replace(_:)`: `PUT /api/v2/guardian/factors/sms/templates`

### `Auth0Contracts2.Guardian.Policies`

- `list()`: `GET /api/v2/guardian/policies`
- `replace(_:)`: `PUT /api/v2/guardian/policies`

### `Auth0Contracts2.Guardian.Settings`

- `get()`: `GET /api/v2/guardian/settings`
- `replace(_:)`: `PUT /api/v2/guardian/settings`

### `Auth0Contracts3.Hooks`

- `list(_:)`: `GET /api/v2/hooks`
- `create(_:)`: `POST /api/v2/hooks`
- `get(id:_:)`: `GET /api/v2/hooks/{id}`
- `update(id:_:)`: `PATCH /api/v2/hooks/{id}`
- `delete(id:)`: `DELETE /api/v2/hooks/{id}`

### `Auth0Contracts3.Hooks.Secrets`

- `get(id:)`: `GET /api/v2/hooks/{id}/secrets`
- `create(id:_:)`: `POST /api/v2/hooks/{id}/secrets`
- `update(id:_:)`: `PATCH /api/v2/hooks/{id}/secrets`
- `delete(id:)`: `DELETE /api/v2/hooks/{id}/secrets`

### `Auth0Contracts3.Jobs`

- `get(id:)`: `GET /api/v2/jobs/{id}`

### `Auth0Contracts3.Jobs.Errors`

- `get(id:)`: `GET /api/v2/jobs/{id}/errors`

### `Auth0Contracts3.Jobs.UsersExports`

- `create(_:)`: `POST /api/v2/jobs/users-exports`

### `Auth0Contracts3.Jobs.UsersImports`

- `create(_:)`: `POST /api/v2/jobs/users-imports`

### `Auth0Contracts3.Jobs.VerificationEmail`

- `create(_:_:)`: `POST /api/v2/jobs/verification-email`

### `Auth0Contracts3.Keys.CustomSigning`

- `get()`: `GET /api/v2/keys/custom-signing`
- `replace(_:)`: `PUT /api/v2/keys/custom-signing`
- `delete()`: `DELETE /api/v2/keys/custom-signing`

### `Auth0Contracts3.Keys.Encryption`

- `list(_:)`: `GET /api/v2/keys/encryption`
- `create(_:)`: `POST /api/v2/keys/encryption`
- `get(kid:)`: `GET /api/v2/keys/encryption/{kid}`
- `update(kid:_:)`: `POST /api/v2/keys/encryption/{kid}`
- `delete(kid:)`: `DELETE /api/v2/keys/encryption/{kid}`
- `wrappingKey(kid:)`: `POST /api/v2/keys/encryption/{kid}/wrapping-key`

### `Auth0Contracts3.Keys.Encryption.Rekey`

- `callAsFunction()`: `POST /api/v2/keys/encryption/rekey`

### `Auth0Contracts3.Keys.NetworkAcls`

- `list()`: `GET /api/v2/keys/network-acls`
- `create(_:)`: `POST /api/v2/keys/network-acls`
- `get(id:)`: `GET /api/v2/keys/network-acls/{id}`
- `delete(id:)`: `DELETE /api/v2/keys/network-acls/{id}`

### `Auth0Contracts3.Keys.Signing`

- `list()`: `GET /api/v2/keys/signing`
- `get(kid:)`: `GET /api/v2/keys/signing/{kid}`

### `Auth0Contracts3.Keys.Signing.Revoke`

- `callAsFunction(kid:)`: `PUT /api/v2/keys/signing/{kid}/revoke`

### `Auth0Contracts3.Keys.Signing.Rotate`

- `callAsFunction()`: `POST /api/v2/keys/signing/rotate`

### `Auth0Contracts3.LogStreams`

- `list()`: `GET /api/v2/log-streams`
- `create(_:)`: `POST /api/v2/log-streams`
- `get(id:)`: `GET /api/v2/log-streams/{id}`
- `update(id:_:)`: `PATCH /api/v2/log-streams/{id}`
- `delete(id:)`: `DELETE /api/v2/log-streams/{id}`

### `Auth0Contracts3.Logs`

- `list(_:)`: `GET /api/v2/logs`
- `get(id:)`: `GET /api/v2/logs/{id}`

### `Auth0Contracts3.NetworkAcls`

- `list(_:)`: `GET /api/v2/network-acls`
- `create(_:)`: `POST /api/v2/network-acls`
- `get(id:)`: `GET /api/v2/network-acls/{id}`
- `replace(id:_:)`: `PUT /api/v2/network-acls/{id}`
- `update(id:_:)`: `PATCH /api/v2/network-acls/{id}`
- `delete(id:)`: `DELETE /api/v2/network-acls/{id}`

### `Auth0Contracts3.Organizations`

- `list(_:)`: `GET /api/v2/organizations`
- `create(_:)`: `POST /api/v2/organizations`
- `get(id:)`: `GET /api/v2/organizations/{id}`
- `update(id:_:)`: `PATCH /api/v2/organizations/{id}`
- `delete(id:)`: `DELETE /api/v2/organizations/{id}`

### `Auth0Contracts3.Organizations.ClientGrants`

- `list(id:_:)`: `GET /api/v2/organizations/{id}/client-grants`
- `create(id:_:)`: `POST /api/v2/organizations/{id}/client-grants`
- `delete(id:grantId:)`: `DELETE /api/v2/organizations/{id}/client-grants/{grantId}`

### `Auth0Contracts3.Organizations.Clients`

- `list(id:_:)`: `GET /api/v2/organizations/{id}/clients`
- `create(id:_:)`: `POST /api/v2/organizations/{id}/clients`
- `delete(id:_:)`: `DELETE /api/v2/organizations/{id}/clients`
- `get(id:clientId:)`: `GET /api/v2/organizations/{id}/clients/{clientId}`
- `update(id:clientId:_:)`: `PATCH /api/v2/organizations/{id}/clients/{clientId}`

### `Auth0Contracts3.Organizations.Connections`

- `list(id:_:)`: `GET /api/v2/organizations/{id}/connections`
- `create(id:_:)`: `POST /api/v2/organizations/{id}/connections`
- `get(id:connectionId:)`: `GET /api/v2/organizations/{id}/connections/{connectionId}`
- `update(id:connectionId:_:)`: `PATCH /api/v2/organizations/{id}/connections/{connectionId}`
- `delete(id:connectionId:)`: `DELETE /api/v2/organizations/{id}/connections/{connectionId}`

### `Auth0Contracts3.Organizations.DiscoveryDomains`

- `list(id:_:)`: `GET /api/v2/organizations/{id}/discovery-domains`
- `create(id:_:)`: `POST /api/v2/organizations/{id}/discovery-domains`
- `get(id:discoveryDomainId:)`: `GET /api/v2/organizations/{id}/discovery-domains/{discoveryDomainId}`
- `update(id:discoveryDomainId:_:)`: `PATCH /api/v2/organizations/{id}/discovery-domains/{discoveryDomainId}`
- `delete(id:discoveryDomainId:)`: `DELETE /api/v2/organizations/{id}/discovery-domains/{discoveryDomainId}`

### `Auth0Contracts3.Organizations.DiscoveryDomains.Name`

- `get(id:discoveryDomain:)`: `GET /api/v2/organizations/{id}/discovery-domains/name/{discoveryDomain}`

### `Auth0Contracts3.Organizations.EnabledConnections`

- `list(id:_:)`: `GET /api/v2/organizations/{id}/enabled_connections`
- `create(id:_:)`: `POST /api/v2/organizations/{id}/enabled_connections`
- `get(id:connectionId:)`: `GET /api/v2/organizations/{id}/enabled_connections/{connectionId}`
- `update(id:connectionId:_:)`: `PATCH /api/v2/organizations/{id}/enabled_connections/{connectionId}`
- `delete(id:connectionId:)`: `DELETE /api/v2/organizations/{id}/enabled_connections/{connectionId}`

### `Auth0Contracts3.Organizations.Groups`

- `list(organizationId:_:)`: `GET /api/v2/organizations/{organizationId}/groups`

### `Auth0Contracts3.Organizations.Groups.Roles`

- `list(organizationId:groupId:_:)`: `GET /api/v2/organizations/{organizationId}/groups/{groupId}/roles`
- `create(organizationId:groupId:_:)`: `POST /api/v2/organizations/{organizationId}/groups/{groupId}/roles`
- `delete(organizationId:groupId:_:)`: `DELETE /api/v2/organizations/{organizationId}/groups/{groupId}/roles`

### `Auth0Contracts3.Organizations.Invitations`

- `list(id:_:)`: `GET /api/v2/organizations/{id}/invitations`
- `create(id:_:_:)`: `POST /api/v2/organizations/{id}/invitations`
- `get(id:invitationId:_:)`: `GET /api/v2/organizations/{id}/invitations/{invitationId}`
- `delete(id:invitationId:)`: `DELETE /api/v2/organizations/{id}/invitations/{invitationId}`

### `Auth0Contracts3.Organizations.Members`

- `list(id:_:)`: `GET /api/v2/organizations/{id}/members`
- `create(id:_:)`: `POST /api/v2/organizations/{id}/members`
- `delete(id:_:)`: `DELETE /api/v2/organizations/{id}/members`

### `Auth0Contracts3.Organizations.Members.EffectiveRoles`

- `list(id:userId:_:)`: `GET /api/v2/organizations/{id}/members/{userId}/effective-roles`

### `Auth0Contracts3.Organizations.Members.EffectiveRoles.Sources.Groups`

- `list(id:userId:_:)`: `GET /api/v2/organizations/{id}/members/{userId}/effective-roles/sources/groups`

### `Auth0Contracts3.Organizations.Members.Roles`

- `list(id:userId:_:)`: `GET /api/v2/organizations/{id}/members/{userId}/roles`
- `create(id:userId:_:)`: `POST /api/v2/organizations/{id}/members/{userId}/roles`
- `delete(id:userId:_:)`: `DELETE /api/v2/organizations/{id}/members/{userId}/roles`

### `Auth0Contracts3.Organizations.Name`

- `get(name:)`: `GET /api/v2/organizations/name/{name}`

### `Auth0Contracts3.Organizations.Roles.Groups`

- `list(organizationId:roleId:_:)`: `GET /api/v2/organizations/{organizationId}/roles/{roleId}/groups`

### `Auth0Contracts3.Organizations.Roles.Members`

- `list(id:roleId:_:)`: `GET /api/v2/organizations/{id}/roles/{roleId}/members`

### `Auth0Contracts3.Organizations.Search`

- `get(_:)`: `GET /api/v2/organizations/search`

### `Auth0Contracts3.Prompts`

- `get()`: `GET /api/v2/prompts`
- `update(_:)`: `PATCH /api/v2/prompts`

### `Auth0Contracts3.Prompts.CustomText`

- `get(prompt:language:)`: `GET /api/v2/prompts/{prompt}/custom-text/{language}`
- `replace(prompt:language:_:)`: `PUT /api/v2/prompts/{prompt}/custom-text/{language}`

### `Auth0Contracts3.Prompts.Partials`

- `get(prompt:)`: `GET /api/v2/prompts/{prompt}/partials`
- `replace(prompt:_:)`: `PUT /api/v2/prompts/{prompt}/partials`

### `Auth0Contracts3.Prompts.Rendering`

- `list(_:)`: `GET /api/v2/prompts/rendering`
- `update(_:)`: `PATCH /api/v2/prompts/rendering`

### `Auth0Contracts3.Prompts.Screen.Rendering`

- `get(prompt:screen:)`: `GET /api/v2/prompts/{prompt}/screen/{screen}/rendering`
- `update(prompt:screen:_:)`: `PATCH /api/v2/prompts/{prompt}/screen/{screen}/rendering`

### `Auth0Contracts3.RateLimitPolicies`

- `list(_:)`: `GET /api/v2/rate-limit-policies`
- `create(_:)`: `POST /api/v2/rate-limit-policies`
- `get(id:)`: `GET /api/v2/rate-limit-policies/{id}`
- `update(id:_:)`: `PATCH /api/v2/rate-limit-policies/{id}`
- `delete(id:)`: `DELETE /api/v2/rate-limit-policies/{id}`

### `Auth0Contracts3.RefreshTokens`

- `list(_:)`: `GET /api/v2/refresh-tokens`
- `get(id:)`: `GET /api/v2/refresh-tokens/{id}`
- `update(id:_:)`: `PATCH /api/v2/refresh-tokens/{id}`
- `delete(id:)`: `DELETE /api/v2/refresh-tokens/{id}`

### `Auth0Contracts3.RefreshTokens.Revoke`

- `callAsFunction(_:)`: `POST /api/v2/refresh-tokens/revoke`

### `Auth0Contracts3.ResourceServers`

- `list(_:)`: `GET /api/v2/resource-servers`
- `create(_:)`: `POST /api/v2/resource-servers`
- `get(id:_:)`: `GET /api/v2/resource-servers/{id}`
- `update(id:_:)`: `PATCH /api/v2/resource-servers/{id}`
- `delete(id:)`: `DELETE /api/v2/resource-servers/{id}`

### `Auth0Contracts3.ResourceServers.Search`

- `get(_:)`: `GET /api/v2/resource-servers/search`

### `Auth0Contracts4.RiskAssessments.Settings`

- `get()`: `GET /api/v2/risk-assessments/settings`
- `update(_:)`: `PATCH /api/v2/risk-assessments/settings`

### `Auth0Contracts4.RiskAssessments.Settings.NewDevice`

- `get()`: `GET /api/v2/risk-assessments/settings/new-device`
- `update(_:)`: `PATCH /api/v2/risk-assessments/settings/new-device`

### `Auth0Contracts4.Roles`

- `list(_:)`: `GET /api/v2/roles`
- `create(_:)`: `POST /api/v2/roles`
- `get(id:)`: `GET /api/v2/roles/{id}`
- `update(id:_:)`: `PATCH /api/v2/roles/{id}`
- `delete(id:)`: `DELETE /api/v2/roles/{id}`

### `Auth0Contracts4.Roles.Groups`

- `get(id:_:)`: `GET /api/v2/roles/{id}/groups`
- `create(id:_:)`: `POST /api/v2/roles/{id}/groups`
- `delete(id:_:)`: `DELETE /api/v2/roles/{id}/groups`

### `Auth0Contracts4.Roles.Permissions`

- `list(id:_:)`: `GET /api/v2/roles/{id}/permissions`
- `create(id:_:)`: `POST /api/v2/roles/{id}/permissions`
- `delete(id:_:)`: `DELETE /api/v2/roles/{id}/permissions`

### `Auth0Contracts4.Roles.Users`

- `list(id:_:)`: `GET /api/v2/roles/{id}/users`
- `create(id:_:)`: `POST /api/v2/roles/{id}/users`

### `Auth0Contracts4.Rules`

- `list(_:)`: `GET /api/v2/rules`
- `create(_:)`: `POST /api/v2/rules`
- `get(id:_:)`: `GET /api/v2/rules/{id}`
- `update(id:_:)`: `PATCH /api/v2/rules/{id}`
- `delete(id:)`: `DELETE /api/v2/rules/{id}`

### `Auth0Contracts4.RulesConfigs`

- `list()`: `GET /api/v2/rules-configs`
- `replace(key:_:)`: `PUT /api/v2/rules-configs/{key}`
- `delete(key:)`: `DELETE /api/v2/rules-configs/{key}`

### `Auth0Contracts4.SelfServiceProfiles`

- `list(_:)`: `GET /api/v2/self-service-profiles`
- `create(_:)`: `POST /api/v2/self-service-profiles`
- `get(id:)`: `GET /api/v2/self-service-profiles/{id}`
- `update(id:_:)`: `PATCH /api/v2/self-service-profiles/{id}`
- `delete(id:)`: `DELETE /api/v2/self-service-profiles/{id}`
- `ssoTicketId(id:_:_:)`: `POST /api/v2/self-service-profiles/{id}/sso-ticket`

### `Auth0Contracts4.SelfServiceProfiles.CustomText`

- `list(id:language:page:)`: `GET /api/v2/self-service-profiles/{id}/custom-text/{language}/{page}`
- `replace(id:language:page:_:)`: `PUT /api/v2/self-service-profiles/{id}/custom-text/{language}/{page}`

### `Auth0Contracts4.SelfServiceProfiles.SsoTicket`

- `revoke(profileId:id:)`: `POST /api/v2/self-service-profiles/{profileId}/sso-ticket/{id}/revoke`

### `Auth0Contracts4.Sessions`

- `get(id:)`: `GET /api/v2/sessions/{id}`
- `update(id:_:)`: `PATCH /api/v2/sessions/{id}`
- `delete(id:)`: `DELETE /api/v2/sessions/{id}`
- `revoke(id:)`: `POST /api/v2/sessions/{id}/revoke`

### `Auth0Contracts4.Stats.ActiveUsers`

- `get()`: `GET /api/v2/stats/active-users`

### `Auth0Contracts4.Stats.Daily`

- `list(_:)`: `GET /api/v2/stats/daily`

### `Auth0Contracts4.SupplementalSignals`

- `get()`: `GET /api/v2/supplemental-signals`
- `update(_:)`: `PATCH /api/v2/supplemental-signals`

### `Auth0Contracts4.Tenants.Settings`

- `get(_:)`: `GET /api/v2/tenants/settings`
- `update(_:)`: `PATCH /api/v2/tenants/settings`

### `Auth0Contracts4.Tickets.EmailVerification`

- `create(_:_:)`: `POST /api/v2/tickets/email-verification`

### `Auth0Contracts4.Tickets.PasswordChange`

- `create(_:_:)`: `POST /api/v2/tickets/password-change`

### `Auth0Contracts4.TokenExchangeProfiles`

- `list(_:)`: `GET /api/v2/token-exchange-profiles`
- `create(_:)`: `POST /api/v2/token-exchange-profiles`
- `get(id:)`: `GET /api/v2/token-exchange-profiles/{id}`
- `update(id:_:)`: `PATCH /api/v2/token-exchange-profiles/{id}`
- `delete(id:)`: `DELETE /api/v2/token-exchange-profiles/{id}`

### `Auth0Contracts4.UserAttributeProfiles`

- `list(_:)`: `GET /api/v2/user-attribute-profiles`
- `create(_:)`: `POST /api/v2/user-attribute-profiles`
- `get(id:)`: `GET /api/v2/user-attribute-profiles/{id}`
- `update(id:_:)`: `PATCH /api/v2/user-attribute-profiles/{id}`
- `delete(id:)`: `DELETE /api/v2/user-attribute-profiles/{id}`

### `Auth0Contracts4.UserAttributeProfiles.Templates`

- `get()`: `GET /api/v2/user-attribute-profiles/templates`
- `get(id:)`: `GET /api/v2/user-attribute-profiles/templates/{id}`

### `Auth0Contracts4.UserBlocks`

- `get(_:)`: `GET /api/v2/user-blocks`
- `delete(_:)`: `DELETE /api/v2/user-blocks`
- `list(id:_:)`: `GET /api/v2/user-blocks/{id}`
- `delete(id:)`: `DELETE /api/v2/user-blocks/{id}`

### `Auth0Contracts4.Users`

- `list(_:)`: `GET /api/v2/users`
- `create(_:_:)`: `POST /api/v2/users`
- `get(id:_:)`: `GET /api/v2/users/{id}`
- `update(id:_:_:)`: `PATCH /api/v2/users/{id}`
- `delete(id:)`: `DELETE /api/v2/users/{id}`
- `recoveryCodeRegeneration(id:)`: `POST /api/v2/users/{id}/recovery-code-regeneration`
- `revokeAccess(id:_:)`: `POST /api/v2/users/{id}/revoke-access`

### `Auth0Contracts4.Users.AuthenticationMethods`

- `list(id:_:)`: `GET /api/v2/users/{id}/authentication-methods`
- `create(id:_:)`: `POST /api/v2/users/{id}/authentication-methods`
- `replace(id:_:)`: `PUT /api/v2/users/{id}/authentication-methods`
- `delete(id:)`: `DELETE /api/v2/users/{id}/authentication-methods`
- `get(id:authenticationMethodId:)`: `GET /api/v2/users/{id}/authentication-methods/{authenticationMethodId}`
- `update(id:authenticationMethodId:_:)`: `PATCH /api/v2/users/{id}/authentication-methods/{authenticationMethodId}`
- `delete(id:authenticationMethodId:)`: `DELETE /api/v2/users/{id}/authentication-methods/{authenticationMethodId}`

### `Auth0Contracts4.Users.Authenticators`

- `delete(id:)`: `DELETE /api/v2/users/{id}/authenticators`

### `Auth0Contracts4.Users.ConnectedAccounts`

- `list(id:_:)`: `GET /api/v2/users/{id}/connected-accounts`

### `Auth0Contracts4.Users.EffectivePermissions`

- `list(id:_:)`: `GET /api/v2/users/{id}/effective-permissions`

### `Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles`

- `list(id:_:)`: `GET /api/v2/users/{id}/effective-permissions/sources/effective-roles`

### `Auth0Contracts4.Users.EffectiveRoles`

- `list(id:_:)`: `GET /api/v2/users/{id}/effective-roles`

### `Auth0Contracts4.Users.EffectiveRoles.Sources.Groups`

- `list(id:_:)`: `GET /api/v2/users/{id}/effective-roles/sources/groups`

### `Auth0Contracts4.Users.Enrollments`

- `list(id:)`: `GET /api/v2/users/{id}/enrollments`

### `Auth0Contracts4.Users.Groups`

- `get(id:_:)`: `GET /api/v2/users/{id}/groups`

### `Auth0Contracts4.Users.Identities`

- `create(id:_:)`: `POST /api/v2/users/{id}/identities`
- `delete(id:provider:userId:)`: `DELETE /api/v2/users/{id}/identities/{provider}/{userId}`

### `Auth0Contracts4.Users.Logs`

- `list(id:_:)`: `GET /api/v2/users/{id}/logs`

### `Auth0Contracts4.Users.Multifactor`

- `delete(id:provider:)`: `DELETE /api/v2/users/{id}/multifactor/{provider}`

### `Auth0Contracts4.Users.Multifactor.Actions.InvalidateRememberBrowser`

- `callAsFunction(id:)`: `POST /api/v2/users/{id}/multifactor/actions/invalidate-remember-browser`

### `Auth0Contracts4.Users.Organizations`

- `list(id:_:)`: `GET /api/v2/users/{id}/organizations`

### `Auth0Contracts4.Users.Permissions`

- `list(id:_:)`: `GET /api/v2/users/{id}/permissions`
- `create(id:_:)`: `POST /api/v2/users/{id}/permissions`
- `delete(id:_:)`: `DELETE /api/v2/users/{id}/permissions`

### `Auth0Contracts4.Users.RefreshTokens`

- `list(userId:_:)`: `GET /api/v2/users/{userId}/refresh-tokens`
- `delete(userId:)`: `DELETE /api/v2/users/{userId}/refresh-tokens`

### `Auth0Contracts4.Users.RiskAssessments.Clear`

- `callAsFunction(id:_:)`: `POST /api/v2/users/{id}/risk-assessments/clear`

### `Auth0Contracts4.Users.Roles`

- `list(id:_:)`: `GET /api/v2/users/{id}/roles`
- `create(id:_:)`: `POST /api/v2/users/{id}/roles`
- `delete(id:_:)`: `DELETE /api/v2/users/{id}/roles`

### `Auth0Contracts4.Users.Sessions`

- `list(userId:_:)`: `GET /api/v2/users/{userId}/sessions`
- `delete(userId:)`: `DELETE /api/v2/users/{userId}/sessions`

### `Auth0Contracts4.UsersByEmail`

- `list(_:)`: `GET /api/v2/users-by-email`

### `Auth0Contracts4.VerifiableCredentials.Verification.Templates`

- `list(_:)`: `GET /api/v2/verifiable-credentials/verification/templates`
- `create(_:)`: `POST /api/v2/verifiable-credentials/verification/templates`
- `get(id:)`: `GET /api/v2/verifiable-credentials/verification/templates/{id}`
- `update(id:_:)`: `PATCH /api/v2/verifiable-credentials/verification/templates/{id}`
- `delete(id:)`: `DELETE /api/v2/verifiable-credentials/verification/templates/{id}`

## Laws

- `Auth0.API.Laws.reads(_:)`

## Left out

- Auth0's other APIs (the Authentication API, My Account and My Organization): this package is the Management API.
- An end for the stream of `GET /events`: Auth0 states none, so the stream ends where Auth0 closes it, and a stream that is cut off cannot be told from one that ended. Resume from the last `offset`.
- Getting a management token: `Auth0.client(at:token:over:)` sends the token it is given.

## Notice

`Tests/Fixtures/openapi.json` is Auth0's own description, 479 operations, copied unchanged from [auth0/docs-v2](https://github.com/auth0/docs-v2/blob/60b3ea46db18/main/docs/oas/management/v2/management-api-oas.json), which is archived. It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Auth0, which neither makes nor endorses it.

The generated code differs from the description where the corrections in `Tests/Fixtures/profile.json` say: a part of `GET /events` is the event's name and its data, as Auth0 sends it. `swift run --traits Generator "Auth0 Generator" generate --description Tests/Fixtures/openapi.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
