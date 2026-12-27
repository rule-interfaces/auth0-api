#if (os(macOS) || os(Linux)) && !DEBUG
    import Auth0_Contracts_3
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Auth0Contracts3.Hooks.Secrets.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Hooks.Secrets.Get.route) }
            Self.record("Auth0Contracts3.Hooks.Secrets.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Hooks.Secrets.Create.route) }
            Self.record("Auth0Contracts3.Hooks.Secrets.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Hooks.Secrets.Update.route) }
            Self.record("Auth0Contracts3.Hooks.Secrets.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Hooks.Secrets.Delete.route) }
            Self.record("Auth0Contracts3.Hooks.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Hooks.List.route) }
            Self.record("Auth0Contracts3.Hooks.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Hooks.Create.route) }
            Self.record("Auth0Contracts3.Hooks.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Hooks.Get.route) }
            Self.record("Auth0Contracts3.Hooks.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Hooks.Update.route) }
            Self.record("Auth0Contracts3.Hooks.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Hooks.Delete.route) }
            Self.record("Auth0Contracts3.Jobs.UsersExports.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Jobs.UsersExports.Create.route) }
            Self.record("Auth0Contracts3.Jobs.UsersImports.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Jobs.UsersImports.Create.route) }
            Self.record("Auth0Contracts3.Jobs.VerificationEmail.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Jobs.VerificationEmail.Create.route) }
            Self.record("Auth0Contracts3.Jobs.Errors.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Jobs.Errors.Get.route) }
            Self.record("Auth0Contracts3.Jobs.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Jobs.Get.route) }
            Self.record("Auth0Contracts3.Keys.CustomSigning.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.CustomSigning.Get.route) }
            Self.record("Auth0Contracts3.Keys.CustomSigning.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.CustomSigning.Replace.route) }
            Self.record("Auth0Contracts3.Keys.CustomSigning.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.CustomSigning.Delete.route) }
            Self.record("Auth0Contracts3.Keys.Encryption.Rekey.Run.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.Encryption.Rekey.Run.route) }
            Self.record("Auth0Contracts3.Keys.Encryption.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.Encryption.List.route) }
            Self.record("Auth0Contracts3.Keys.Encryption.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.Encryption.Create.route) }
            Self.record("Auth0Contracts3.Keys.Encryption.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.Encryption.Get.route) }
            Self.record("Auth0Contracts3.Keys.Encryption.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Keys.Encryption.Update.route) }
            Self.record("Auth0Contracts3.Keys.Encryption.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.Encryption.Delete.route) }
            Self.record("Auth0Contracts3.Keys.Encryption.WrappingKey.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Keys.Encryption.WrappingKey.route) }
            Self.record("Auth0Contracts3.Keys.NetworkAcls.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.NetworkAcls.List.route) }
            Self.record("Auth0Contracts3.Keys.NetworkAcls.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.NetworkAcls.Create.route) }
            Self.record("Auth0Contracts3.Keys.NetworkAcls.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.NetworkAcls.Get.route) }
            Self.record("Auth0Contracts3.Keys.NetworkAcls.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.NetworkAcls.Delete.route) }
            Self.record("Auth0Contracts3.Keys.Signing.Rotate.Run.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.Signing.Rotate.Run.route) }
            Self.record("Auth0Contracts3.Keys.Signing.Revoke.Run.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Keys.Signing.Revoke.Run.route) }
            Self.record("Auth0Contracts3.Keys.Signing.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.Signing.List.route) }
            Self.record("Auth0Contracts3.Keys.Signing.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Keys.Signing.Get.route) }
            Self.record("Auth0Contracts3.LogStreams.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.LogStreams.List.route) }
            Self.record("Auth0Contracts3.LogStreams.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts3.LogStreams.Create.route) }
            Self.record("Auth0Contracts3.LogStreams.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.LogStreams.Get.route) }
            Self.record("Auth0Contracts3.LogStreams.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts3.LogStreams.Update.route) }
            Self.record("Auth0Contracts3.LogStreams.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts3.LogStreams.Delete.route) }
            Self.record("Auth0Contracts3.Logs.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Logs.List.route) }
            Self.record("Auth0Contracts3.Logs.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Logs.Get.route) }
            Self.record("Auth0Contracts3.NetworkAcls.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.NetworkAcls.List.route) }
            Self.record("Auth0Contracts3.NetworkAcls.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts3.NetworkAcls.Create.route) }
            Self.record("Auth0Contracts3.NetworkAcls.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.NetworkAcls.Get.route) }
            Self.record("Auth0Contracts3.NetworkAcls.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts3.NetworkAcls.Replace.route) }
            Self.record("Auth0Contracts3.NetworkAcls.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts3.NetworkAcls.Update.route) }
            Self.record("Auth0Contracts3.NetworkAcls.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts3.NetworkAcls.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.Name.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Organizations.Name.Get.route) }
            Self.record("Auth0Contracts3.Organizations.Search.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Organizations.Search.Get.route) }
            Self.record("Auth0Contracts3.Organizations.ClientGrants.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.ClientGrants.List.route) }
            Self.record("Auth0Contracts3.Organizations.ClientGrants.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.ClientGrants.Create.route) }
            Self.record("Auth0Contracts3.Organizations.ClientGrants.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.ClientGrants.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("Auth0Contracts3.Organizations.Clients.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Clients.List.route) }
            Self.record("Auth0Contracts3.Organizations.Clients.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Clients.Create.route) }
            Self.record("Auth0Contracts3.Organizations.Clients.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Clients.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.Clients.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Clients.Get.route) }
            Self.record("Auth0Contracts3.Organizations.Clients.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Clients.Update.route) }
            Self.record("Auth0Contracts3.Organizations.Connections.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Connections.List.route) }
            Self.record("Auth0Contracts3.Organizations.Connections.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Connections.Create.route) }
            Self.record("Auth0Contracts3.Organizations.Connections.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Connections.Get.route) }
            Self.record("Auth0Contracts3.Organizations.Connections.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Connections.Update.route) }
            Self.record("Auth0Contracts3.Organizations.Connections.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Connections.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.DiscoveryDomains.Name.Get.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.DiscoveryDomains.Name.Get.route) }
            Self.record("Auth0Contracts3.Organizations.DiscoveryDomains.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.DiscoveryDomains.List.route) }
            Self.record("Auth0Contracts3.Organizations.DiscoveryDomains.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.DiscoveryDomains.Create.route) }
            Self.record("Auth0Contracts3.Organizations.DiscoveryDomains.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.DiscoveryDomains.Get.route) }
            Self.record("Auth0Contracts3.Organizations.DiscoveryDomains.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.DiscoveryDomains.Update.route) }
            Self.record("Auth0Contracts3.Organizations.DiscoveryDomains.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.DiscoveryDomains.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.EnabledConnections.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.EnabledConnections.List.route) }
            Self.record("Auth0Contracts3.Organizations.EnabledConnections.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.EnabledConnections.Create.route) }
            Self.record("Auth0Contracts3.Organizations.EnabledConnections.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.EnabledConnections.Get.route) }
            Self.record("Auth0Contracts3.Organizations.EnabledConnections.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.EnabledConnections.Update.route) }
            Self.record("Auth0Contracts3.Organizations.EnabledConnections.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.EnabledConnections.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.Invitations.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Invitations.List.route) }
            Self.record("Auth0Contracts3.Organizations.Invitations.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Invitations.Create.route) }
            Self.record("Auth0Contracts3.Organizations.Invitations.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Invitations.Get.route) }
            Self.record("Auth0Contracts3.Organizations.Invitations.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Invitations.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.Members.EffectiveRoles.Sources.Groups.List.route", expected: 4) {
                Benchmark.consume(Auth0Contracts3.Organizations.Members.EffectiveRoles.Sources.Groups.List.route)
            }
            Self.record("Auth0Contracts3.Organizations.Members.EffectiveRoles.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Members.EffectiveRoles.List.route) }
            Self.record("Auth0Contracts3.Organizations.Members.Roles.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Members.Roles.List.route) }
            Self.record("Auth0Contracts3.Organizations.Members.Roles.Create.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Members.Roles.Create.route) }
            Self.record("Auth0Contracts3.Organizations.Members.Roles.Delete.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Members.Roles.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.Members.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Members.List.route) }
            Self.record("Auth0Contracts3.Organizations.Members.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Members.Create.route) }
            Self.record("Auth0Contracts3.Organizations.Members.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Members.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.Roles.Members.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Roles.Members.List.route) }
            Self.record("Auth0Contracts3.Organizations.Roles.Groups.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Roles.Groups.List.route) }
            Self.record("Auth0Contracts3.Organizations.Groups.Roles.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Groups.Roles.List.route) }
            Self.record("Auth0Contracts3.Organizations.Groups.Roles.Create.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Groups.Roles.Create.route) }
            Self.record("Auth0Contracts3.Organizations.Groups.Roles.Delete.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Groups.Roles.Delete.route) }
            Self.record("Auth0Contracts3.Organizations.Groups.List.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Organizations.Groups.List.route) }
            Self.record("Auth0Contracts3.Organizations.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Organizations.List.route) }
            Self.record("Auth0Contracts3.Organizations.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Organizations.Create.route) }
            Self.record("Auth0Contracts3.Organizations.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Organizations.Get.route) }
            Self.record("Auth0Contracts3.Organizations.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Organizations.Update.route) }
            Self.record("Auth0Contracts3.Organizations.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Organizations.Delete.route) }
            Self.record("Auth0Contracts3.Prompts.Rendering.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Prompts.Rendering.List.route) }
            Self.record("Auth0Contracts3.Prompts.Rendering.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Prompts.Rendering.Update.route) }
            Self.record("Auth0Contracts3.Prompts.CustomText.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Prompts.CustomText.Get.route) }
            Self.record("Auth0Contracts3.Prompts.CustomText.Replace.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Prompts.CustomText.Replace.route) }
            Self.record("Auth0Contracts3.Prompts.Partials.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Prompts.Partials.Get.route) }
            Self.record("Auth0Contracts3.Prompts.Partials.Replace.route", expected: 3) { Benchmark.consume(Auth0Contracts3.Prompts.Partials.Replace.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("Auth0Contracts3.Prompts.Screen.Rendering.Get.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Prompts.Screen.Rendering.Get.route) }
            Self.record("Auth0Contracts3.Prompts.Screen.Rendering.Update.route", expected: 4) { Benchmark.consume(Auth0Contracts3.Prompts.Screen.Rendering.Update.route) }
            Self.record("Auth0Contracts3.Prompts.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Prompts.Get.route) }
            Self.record("Auth0Contracts3.Prompts.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts3.Prompts.Update.route) }
            Self.record("Auth0Contracts3.RateLimitPolicies.List.route", expected: 3) { Benchmark.consume(Auth0Contracts3.RateLimitPolicies.List.route) }
            Self.record("Auth0Contracts3.RateLimitPolicies.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.RateLimitPolicies.Create.route) }
            Self.record("Auth0Contracts3.RateLimitPolicies.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.RateLimitPolicies.Get.route) }
            Self.record("Auth0Contracts3.RateLimitPolicies.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts3.RateLimitPolicies.Update.route) }
            Self.record("Auth0Contracts3.RateLimitPolicies.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.RateLimitPolicies.Delete.route) }
            Self.record("Auth0Contracts3.RefreshTokens.Revoke.Run.route", expected: 2) { Benchmark.consume(Auth0Contracts3.RefreshTokens.Revoke.Run.route) }
            Self.record("Auth0Contracts3.RefreshTokens.List.route", expected: 2) { Benchmark.consume(Auth0Contracts3.RefreshTokens.List.route) }
            Self.record("Auth0Contracts3.RefreshTokens.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts3.RefreshTokens.Get.route) }
            Self.record("Auth0Contracts3.RefreshTokens.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts3.RefreshTokens.Update.route) }
            Self.record("Auth0Contracts3.RefreshTokens.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts3.RefreshTokens.Delete.route) }
            Self.record("Auth0Contracts3.ResourceServers.Search.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts3.ResourceServers.Search.Get.route) }
            Self.record("Auth0Contracts3.ResourceServers.List.route", expected: 3) { Benchmark.consume(Auth0Contracts3.ResourceServers.List.route) }
            Self.record("Auth0Contracts3.ResourceServers.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts3.ResourceServers.Create.route) }
            Self.record("Auth0Contracts3.ResourceServers.Get.route", expected: 4) { Benchmark.consume(Auth0Contracts3.ResourceServers.Get.route) }
            Self.record("Auth0Contracts3.ResourceServers.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts3.ResourceServers.Update.route) }
            Self.record("Auth0Contracts3.ResourceServers.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts3.ResourceServers.Delete.route) }
        }
    }
#endif
