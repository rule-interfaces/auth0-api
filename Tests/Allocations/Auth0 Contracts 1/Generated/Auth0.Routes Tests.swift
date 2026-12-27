#if (os(macOS) || os(Linux)) && !DEBUG
    import Auth0_Contracts_1
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Auth0Contracts1.Actions.Actions.Versions.List.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Versions.List.route) }
            Self.record("Auth0Contracts1.Actions.Actions.Versions.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Versions.Get.route) }
            Self.record("Auth0Contracts1.Actions.Actions.Versions.Deploy.route", expected: 4) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Versions.Deploy.route) }
            Self.record("Auth0Contracts1.Actions.Actions.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Actions.List.route) }
            Self.record("Auth0Contracts1.Actions.Actions.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Create.route) }
            Self.record("Auth0Contracts1.Actions.Actions.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Get.route) }
            Self.record("Auth0Contracts1.Actions.Actions.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Update.route) }
            Self.record("Auth0Contracts1.Actions.Actions.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Delete.route) }
            Self.record("Auth0Contracts1.Actions.Actions.Deploy.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Deploy.route) }
            Self.record("Auth0Contracts1.Actions.Actions.Test.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Actions.Test.route) }
            Self.record("Auth0Contracts1.Actions.Executions.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Executions.Get.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Actions.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Actions.Get.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Versions.List.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Versions.List.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Versions.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Versions.Create.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Versions.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Versions.Get.route) }
            Self.record("Auth0Contracts1.Actions.Modules.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Modules.List.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Create.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Get.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Update.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Delete.route) }
            Self.record("Auth0Contracts1.Actions.Modules.Rollback.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Modules.Rollback.route) }
            Self.record("Auth0Contracts1.Actions.Triggers.Bindings.List.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Triggers.Bindings.List.route) }
            Self.record("Auth0Contracts1.Actions.Triggers.Bindings.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Actions.Triggers.Bindings.Update.route) }
            Self.record("Auth0Contracts1.Actions.Triggers.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Actions.Triggers.List.route) }
            Self.record("Auth0Contracts1.Agents.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Agents.List.route) }
            Self.record("Auth0Contracts1.Agents.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Agents.Create.route) }
            Self.record("Auth0Contracts1.Agents.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Agents.Get.route) }
            Self.record("Auth0Contracts1.Agents.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Agents.Update.route) }
            Self.record("Auth0Contracts1.Agents.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Agents.Delete.route) }
            Self.record("Auth0Contracts1.Anomaly.Blocks.Ips.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Anomaly.Blocks.Ips.Get.route) }
            Self.record("Auth0Contracts1.Anomaly.Blocks.Ips.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Anomaly.Blocks.Ips.Delete.route) }
            Self.record("Auth0Contracts1.AttackProtection.BotDetection.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.AttackProtection.BotDetection.Get.route) }
            Self.record("Auth0Contracts1.AttackProtection.BotDetection.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts1.AttackProtection.BotDetection.Update.route) }
            Self.record("Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Get.route", expected: 4) {
                Benchmark.consume(Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Get.route)
            }
            Self.record("Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Update.route", expected: 4) {
                Benchmark.consume(Auth0Contracts1.AttackProtection.BreachedPasswordDetection.Update.route)
            }
            Self.record("Auth0Contracts1.AttackProtection.BruteForceProtection.Get.route", expected: 4) { Benchmark.consume(Auth0Contracts1.AttackProtection.BruteForceProtection.Get.route) }
            Self.record("Auth0Contracts1.AttackProtection.BruteForceProtection.Update.route", expected: 4) { Benchmark.consume(Auth0Contracts1.AttackProtection.BruteForceProtection.Update.route) }
            Self.record("Auth0Contracts1.AttackProtection.Captcha.Policies.List.route", expected: 3) { Benchmark.consume(Auth0Contracts1.AttackProtection.Captcha.Policies.List.route) }
            Self.record("Auth0Contracts1.AttackProtection.Captcha.Policies.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts1.AttackProtection.Captcha.Policies.Create.route) }
            Self.record("Auth0Contracts1.AttackProtection.Captcha.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.AttackProtection.Captcha.Get.route) }
            Self.record("Auth0Contracts1.AttackProtection.Captcha.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts1.AttackProtection.Captcha.Update.route) }
            Self.record("Auth0Contracts1.AttackProtection.PhoneProviderProtection.Get.route", expected: 4) { Benchmark.consume(Auth0Contracts1.AttackProtection.PhoneProviderProtection.Get.route) }
            Self.record("Auth0Contracts1.AttackProtection.PhoneProviderProtection.Update.route", expected: 4) {
                Benchmark.consume(Auth0Contracts1.AttackProtection.PhoneProviderProtection.Update.route)
            }
            Self.record("Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Get.route", expected: 4) { Benchmark.consume(Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Get.route) }
            Self.record("Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Update.route", expected: 4) {
                Benchmark.consume(Auth0Contracts1.AttackProtection.SuspiciousIpThrottling.Update.route)
            }
            Self.record("Auth0Contracts1.Branding.Phone.Providers.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Providers.List.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Providers.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Providers.Create.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Providers.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Providers.Get.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Providers.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Providers.Update.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Providers.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Providers.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("Auth0Contracts1.Branding.Phone.Providers.Try.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Providers.Try.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Templates.Reset.Run.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Templates.Reset.Run.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Templates.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Templates.List.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Templates.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Templates.Create.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Templates.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Templates.Get.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Templates.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Templates.Update.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Templates.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Templates.Delete.route) }
            Self.record("Auth0Contracts1.Branding.Phone.Templates.Try.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Branding.Phone.Templates.Try.route) }
            Self.record("Auth0Contracts1.Branding.Templates.UniversalLogin.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Templates.UniversalLogin.Get.route) }
            Self.record("Auth0Contracts1.Branding.Templates.UniversalLogin.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Templates.UniversalLogin.Replace.route) }
            Self.record("Auth0Contracts1.Branding.Templates.UniversalLogin.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Templates.UniversalLogin.Delete.route) }
            Self.record("Auth0Contracts1.Branding.Themes.Default.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Themes.Default.Get.route) }
            Self.record("Auth0Contracts1.Branding.Themes.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Themes.Create.route) }
            Self.record("Auth0Contracts1.Branding.Themes.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Branding.Themes.Get.route) }
            Self.record("Auth0Contracts1.Branding.Themes.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Themes.Update.route) }
            Self.record("Auth0Contracts1.Branding.Themes.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Themes.Delete.route) }
            Self.record("Auth0Contracts1.Branding.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Get.route) }
            Self.record("Auth0Contracts1.Branding.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Branding.Update.route) }
            Self.record("Auth0Contracts1.ClientGrants.Search.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.ClientGrants.Search.Get.route) }
            Self.record("Auth0Contracts1.ClientGrants.Organizations.List.route", expected: 3) { Benchmark.consume(Auth0Contracts1.ClientGrants.Organizations.List.route) }
            Self.record("Auth0Contracts1.ClientGrants.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.ClientGrants.List.route) }
            Self.record("Auth0Contracts1.ClientGrants.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.ClientGrants.Create.route) }
            Self.record("Auth0Contracts1.ClientGrants.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.ClientGrants.Get.route) }
            Self.record("Auth0Contracts1.ClientGrants.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.ClientGrants.Update.route) }
            Self.record("Auth0Contracts1.ClientGrants.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.ClientGrants.Delete.route) }
            Self.record("Auth0Contracts1.Clients.Cimd.Preview.Run.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Clients.Cimd.Preview.Run.route) }
            Self.record("Auth0Contracts1.Clients.Cimd.Register.Run.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Clients.Cimd.Register.Run.route) }
            Self.record("Auth0Contracts1.Clients.Search.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Clients.Search.Get.route) }
            Self.record("Auth0Contracts1.Clients.Credentials.List.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Clients.Credentials.List.route) }
            Self.record("Auth0Contracts1.Clients.Credentials.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Clients.Credentials.Create.route) }
            Self.record("Auth0Contracts1.Clients.Credentials.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Clients.Credentials.Get.route) }
            Self.record("Auth0Contracts1.Clients.Credentials.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Clients.Credentials.Update.route) }
            Self.record("Auth0Contracts1.Clients.Credentials.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Clients.Credentials.Delete.route) }
            Self.record("Auth0Contracts1.Clients.Connections.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Clients.Connections.Get.route) }
            Self.record("Auth0Contracts1.Clients.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Clients.List.route) }
            Self.record("Auth0Contracts1.Clients.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Clients.Create.route) }
            Self.record("Auth0Contracts1.Clients.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Clients.Get.route) }
            Self.record("Auth0Contracts1.Clients.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Clients.Update.route) }
            Self.record("Auth0Contracts1.Clients.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Clients.Delete.route) }
            Self.record("Auth0Contracts1.Clients.RotateSecret.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Clients.RotateSecret.route) }
            Self.record("Auth0Contracts1.ConnectionProfiles.Templates.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.ConnectionProfiles.Templates.Get.route) }
            Self.record("Auth0Contracts1.ConnectionProfiles.Templates.GetId.route", expected: 3) { Benchmark.consume(Auth0Contracts1.ConnectionProfiles.Templates.GetId.route) }
            Self.record("Auth0Contracts1.ConnectionProfiles.List.route", expected: 3) { Benchmark.consume(Auth0Contracts1.ConnectionProfiles.List.route) }
            Self.record("Auth0Contracts1.ConnectionProfiles.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts1.ConnectionProfiles.Create.route) }
            Self.record("Auth0Contracts1.ConnectionProfiles.Get.route", expected: 4) { Benchmark.consume(Auth0Contracts1.ConnectionProfiles.Get.route) }
            Self.record("Auth0Contracts1.ConnectionProfiles.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts1.ConnectionProfiles.Update.route) }
            Self.record("Auth0Contracts1.ConnectionProfiles.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts1.ConnectionProfiles.Delete.route) }
            Self.record("Auth0Contracts1.Connections.Clients.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.Clients.Get.route) }
            Self.record("Auth0Contracts1.Connections.Clients.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.Clients.Update.route) }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.DefaultMapping.Get.route", expected: 4) {
                Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.DefaultMapping.Get.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.Synchronizations.Create.route", expected: 5) {
                Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.Synchronizations.Create.route)
            }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Get.route", expected: 5) {
                Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Get.route)
            }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Create.route", expected: 5) {
                Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Create.route)
            }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Replace.route", expected: 5) {
                Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Replace.route)
            }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Delete.route", expected: 5) {
                Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.SynchronizedGroups.Delete.route)
            }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.Get.route) }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.Create.route) }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.Update.route) }
            Self.record("Auth0Contracts1.Connections.DirectoryProvisioning.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.DirectoryProvisioning.Delete.route) }
            Self.record("Auth0Contracts1.Connections.Keys.Rotate.Run.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.Keys.Rotate.Run.route) }
            Self.record("Auth0Contracts1.Connections.Keys.List.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.Keys.List.route) }
            Self.record("Auth0Contracts1.Connections.Keys.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.Keys.Create.route) }
            Self.record("Auth0Contracts1.Connections.ScimConfiguration.DefaultMapping.Get.route", expected: 4) {
                Benchmark.consume(Auth0Contracts1.Connections.ScimConfiguration.DefaultMapping.Get.route)
            }
            Self.record("Auth0Contracts1.Connections.ScimConfiguration.Tokens.List.route", expected: 4) { Benchmark.consume(Auth0Contracts1.Connections.ScimConfiguration.Tokens.List.route) }
            Self.record("Auth0Contracts1.Connections.ScimConfiguration.Tokens.Create.route", expected: 4) { Benchmark.consume(Auth0Contracts1.Connections.ScimConfiguration.Tokens.Create.route) }
            Self.record("Auth0Contracts1.Connections.ScimConfiguration.Tokens.Delete.route", expected: 4) { Benchmark.consume(Auth0Contracts1.Connections.ScimConfiguration.Tokens.Delete.route) }
            Self.record("Auth0Contracts1.Connections.ScimConfiguration.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.ScimConfiguration.Get.route) }
            Self.record("Auth0Contracts1.Connections.ScimConfiguration.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.ScimConfiguration.Create.route) }
            Self.record("Auth0Contracts1.Connections.ScimConfiguration.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.ScimConfiguration.Update.route) }
            Self.record("Auth0Contracts1.Connections.ScimConfiguration.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.ScimConfiguration.Delete.route) }
            Self.record("Auth0Contracts1.Connections.Status.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.Status.Get.route) }
            Self.record("Auth0Contracts1.Connections.Users.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts1.Connections.Users.Delete.route) }
            Self.record("Auth0Contracts1.Connections.List.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Connections.List.route) }
            Self.record("Auth0Contracts1.Connections.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Connections.Create.route) }
            Self.record("Auth0Contracts1.Connections.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Connections.Get.route) }
            Self.record("Auth0Contracts1.Connections.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Connections.Update.route) }
            Self.record("Auth0Contracts1.Connections.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts1.Connections.Delete.route) }
        }
    }
#endif
