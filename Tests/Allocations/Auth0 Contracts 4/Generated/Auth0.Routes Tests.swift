#if (os(macOS) || os(Linux)) && !DEBUG
    import Auth0_Contracts_4
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Auth0Contracts4.RiskAssessments.Settings.NewDevice.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.RiskAssessments.Settings.NewDevice.Get.route) }
            Self.record("Auth0Contracts4.RiskAssessments.Settings.NewDevice.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts4.RiskAssessments.Settings.NewDevice.Update.route) }
            Self.record("Auth0Contracts4.RiskAssessments.Settings.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.RiskAssessments.Settings.Get.route) }
            Self.record("Auth0Contracts4.RiskAssessments.Settings.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts4.RiskAssessments.Settings.Update.route) }
            Self.record("Auth0Contracts4.Roles.Groups.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Roles.Groups.Get.route) }
            Self.record("Auth0Contracts4.Roles.Groups.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Roles.Groups.Create.route) }
            Self.record("Auth0Contracts4.Roles.Groups.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Roles.Groups.Delete.route) }
            Self.record("Auth0Contracts4.Roles.Permissions.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Roles.Permissions.List.route) }
            Self.record("Auth0Contracts4.Roles.Permissions.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Roles.Permissions.Create.route) }
            Self.record("Auth0Contracts4.Roles.Permissions.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Roles.Permissions.Delete.route) }
            Self.record("Auth0Contracts4.Roles.Users.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Roles.Users.List.route) }
            Self.record("Auth0Contracts4.Roles.Users.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Roles.Users.Create.route) }
            Self.record("Auth0Contracts4.Roles.List.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Roles.List.route) }
            Self.record("Auth0Contracts4.Roles.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Roles.Create.route) }
            Self.record("Auth0Contracts4.Roles.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Roles.Get.route) }
            Self.record("Auth0Contracts4.Roles.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Roles.Update.route) }
            Self.record("Auth0Contracts4.Roles.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Roles.Delete.route) }
            Self.record("Auth0Contracts4.Rules.List.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Rules.List.route) }
            Self.record("Auth0Contracts4.Rules.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Rules.Create.route) }
            Self.record("Auth0Contracts4.Rules.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Rules.Get.route) }
            Self.record("Auth0Contracts4.Rules.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Rules.Update.route) }
            Self.record("Auth0Contracts4.Rules.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Rules.Delete.route) }
            Self.record("Auth0Contracts4.RulesConfigs.List.route", expected: 2) { Benchmark.consume(Auth0Contracts4.RulesConfigs.List.route) }
            Self.record("Auth0Contracts4.RulesConfigs.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts4.RulesConfigs.Replace.route) }
            Self.record("Auth0Contracts4.RulesConfigs.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts4.RulesConfigs.Delete.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.CustomText.List.route", expected: 4) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.CustomText.List.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.CustomText.Replace.route", expected: 4) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.CustomText.Replace.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.SsoTicket.Revoke.route", expected: 5) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.SsoTicket.Revoke.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.List.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.Create.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.Get.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.Update.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.Delete.route) }
            Self.record("Auth0Contracts4.SelfServiceProfiles.SsoTicketId.route", expected: 4) { Benchmark.consume(Auth0Contracts4.SelfServiceProfiles.SsoTicketId.route) }
            Self.record("Auth0Contracts4.Sessions.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Sessions.Get.route) }
            Self.record("Auth0Contracts4.Sessions.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Sessions.Update.route) }
            Self.record("Auth0Contracts4.Sessions.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Sessions.Delete.route) }
            Self.record("Auth0Contracts4.Sessions.Revoke.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Sessions.Revoke.route) }
            Self.record("Auth0Contracts4.Stats.ActiveUsers.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Stats.ActiveUsers.Get.route) }
            Self.record("Auth0Contracts4.Stats.Daily.List.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Stats.Daily.List.route) }
            Self.record("Auth0Contracts4.SupplementalSignals.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.SupplementalSignals.Get.route) }
            Self.record("Auth0Contracts4.SupplementalSignals.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts4.SupplementalSignals.Update.route) }
            Self.record("Auth0Contracts4.Tenants.Settings.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Tenants.Settings.Get.route) }
            Self.record("Auth0Contracts4.Tenants.Settings.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Tenants.Settings.Update.route) }
            Self.record("Auth0Contracts4.Tickets.EmailVerification.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Tickets.EmailVerification.Create.route) }
            Self.record("Auth0Contracts4.Tickets.PasswordChange.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Tickets.PasswordChange.Create.route) }
            Self.record("Auth0Contracts4.TokenExchangeProfiles.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.TokenExchangeProfiles.List.route) }
            Self.record("Auth0Contracts4.TokenExchangeProfiles.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.TokenExchangeProfiles.Create.route) }
            Self.record("Auth0Contracts4.TokenExchangeProfiles.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.TokenExchangeProfiles.Get.route) }
            Self.record("Auth0Contracts4.TokenExchangeProfiles.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts4.TokenExchangeProfiles.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("Auth0Contracts4.TokenExchangeProfiles.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.TokenExchangeProfiles.Delete.route) }
            Self.record("Auth0Contracts4.UserAttributeProfiles.Templates.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.UserAttributeProfiles.Templates.Get.route) }
            Self.record("Auth0Contracts4.UserAttributeProfiles.Templates.GetId.route", expected: 3) { Benchmark.consume(Auth0Contracts4.UserAttributeProfiles.Templates.GetId.route) }
            Self.record("Auth0Contracts4.UserAttributeProfiles.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.UserAttributeProfiles.List.route) }
            Self.record("Auth0Contracts4.UserAttributeProfiles.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.UserAttributeProfiles.Create.route) }
            Self.record("Auth0Contracts4.UserAttributeProfiles.Get.route", expected: 4) { Benchmark.consume(Auth0Contracts4.UserAttributeProfiles.Get.route) }
            Self.record("Auth0Contracts4.UserAttributeProfiles.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts4.UserAttributeProfiles.Update.route) }
            Self.record("Auth0Contracts4.UserAttributeProfiles.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.UserAttributeProfiles.Delete.route) }
            Self.record("Auth0Contracts4.UserBlocks.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts4.UserBlocks.Get.route) }
            Self.record("Auth0Contracts4.UserBlocks.DeleteQuery.route", expected: 2) { Benchmark.consume(Auth0Contracts4.UserBlocks.DeleteQuery.route) }
            Self.record("Auth0Contracts4.UserBlocks.List.route", expected: 2) { Benchmark.consume(Auth0Contracts4.UserBlocks.List.route) }
            Self.record("Auth0Contracts4.UserBlocks.DeleteId.route", expected: 2) { Benchmark.consume(Auth0Contracts4.UserBlocks.DeleteId.route) }
            Self.record("Auth0Contracts4.Users.AuthenticationMethods.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.AuthenticationMethods.List.route) }
            Self.record("Auth0Contracts4.Users.AuthenticationMethods.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.AuthenticationMethods.Create.route) }
            Self.record("Auth0Contracts4.Users.AuthenticationMethods.Replace.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.AuthenticationMethods.Replace.route) }
            Self.record("Auth0Contracts4.Users.AuthenticationMethods.DeleteId.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.AuthenticationMethods.DeleteId.route) }
            Self.record("Auth0Contracts4.Users.AuthenticationMethods.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.AuthenticationMethods.Get.route) }
            Self.record("Auth0Contracts4.Users.AuthenticationMethods.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.AuthenticationMethods.Update.route) }
            Self.record("Auth0Contracts4.Users.AuthenticationMethods.DeleteIdAuthenticationMethodId.route", expected: 3) {
                Benchmark.consume(Auth0Contracts4.Users.AuthenticationMethods.DeleteIdAuthenticationMethodId.route)
            }
            Self.record("Auth0Contracts4.Users.Authenticators.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Authenticators.Delete.route) }
            Self.record("Auth0Contracts4.Users.ConnectedAccounts.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.ConnectedAccounts.List.route) }
            Self.record("Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles.List.route", expected: 4) {
                Benchmark.consume(Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles.List.route)
            }
            Self.record("Auth0Contracts4.Users.EffectivePermissions.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.EffectivePermissions.List.route) }
            Self.record("Auth0Contracts4.Users.EffectiveRoles.Sources.Groups.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.EffectiveRoles.Sources.Groups.List.route) }
            Self.record("Auth0Contracts4.Users.EffectiveRoles.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.EffectiveRoles.List.route) }
            Self.record("Auth0Contracts4.Users.Enrollments.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Enrollments.List.route) }
            Self.record("Auth0Contracts4.Users.Groups.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Groups.Get.route) }
            Self.record("Auth0Contracts4.Users.Identities.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Identities.Create.route) }
            Self.record("Auth0Contracts4.Users.Identities.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Identities.Delete.route) }
            Self.record("Auth0Contracts4.Users.Logs.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Logs.List.route) }
            Self.record("Auth0Contracts4.Users.Multifactor.Actions.InvalidateRememberBrowser.Run.route", expected: 4) {
                Benchmark.consume(Auth0Contracts4.Users.Multifactor.Actions.InvalidateRememberBrowser.Run.route)
            }
            Self.record("Auth0Contracts4.Users.Multifactor.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Multifactor.Delete.route) }
            Self.record("Auth0Contracts4.Users.Organizations.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Organizations.List.route) }
            Self.record("Auth0Contracts4.Users.Permissions.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Permissions.List.route) }
            Self.record("Auth0Contracts4.Users.Permissions.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Permissions.Create.route) }
            Self.record("Auth0Contracts4.Users.Permissions.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Permissions.Delete.route) }
            Self.record("Auth0Contracts4.Users.RiskAssessments.Clear.Run.route", expected: 4) { Benchmark.consume(Auth0Contracts4.Users.RiskAssessments.Clear.Run.route) }
            Self.record("Auth0Contracts4.Users.Roles.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Roles.List.route) }
            Self.record("Auth0Contracts4.Users.Roles.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Roles.Create.route) }
            Self.record("Auth0Contracts4.Users.Roles.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Roles.Delete.route) }
            Self.record("Auth0Contracts4.Users.RefreshTokens.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.RefreshTokens.List.route) }
            Self.record("Auth0Contracts4.Users.RefreshTokens.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.RefreshTokens.Delete.route) }
            Self.record("Auth0Contracts4.Users.Sessions.List.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Sessions.List.route) }
            Self.record("Auth0Contracts4.Users.Sessions.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.Sessions.Delete.route) }
            Self.record("Auth0Contracts4.Users.List.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Users.List.route) }
            Self.record("Auth0Contracts4.Users.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Users.Create.route) }
            Self.record("Auth0Contracts4.Users.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Users.Get.route) }
            Self.record("Auth0Contracts4.Users.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Users.Update.route) }
            Self.record("Auth0Contracts4.Users.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts4.Users.Delete.route) }
            Self.record("Auth0Contracts4.Users.RecoveryCodeRegeneration.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.RecoveryCodeRegeneration.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("Auth0Contracts4.Users.RevokeAccess.route", expected: 3) { Benchmark.consume(Auth0Contracts4.Users.RevokeAccess.route) }
            Self.record("Auth0Contracts4.UsersByEmail.List.route", expected: 2) { Benchmark.consume(Auth0Contracts4.UsersByEmail.List.route) }
            Self.record("Auth0Contracts4.VerifiableCredentials.Verification.Templates.List.route", expected: 3) {
                Benchmark.consume(Auth0Contracts4.VerifiableCredentials.Verification.Templates.List.route)
            }
            Self.record("Auth0Contracts4.VerifiableCredentials.Verification.Templates.Create.route", expected: 3) {
                Benchmark.consume(Auth0Contracts4.VerifiableCredentials.Verification.Templates.Create.route)
            }
            Self.record("Auth0Contracts4.VerifiableCredentials.Verification.Templates.Get.route", expected: 3) {
                Benchmark.consume(Auth0Contracts4.VerifiableCredentials.Verification.Templates.Get.route)
            }
            Self.record("Auth0Contracts4.VerifiableCredentials.Verification.Templates.Update.route", expected: 3) {
                Benchmark.consume(Auth0Contracts4.VerifiableCredentials.Verification.Templates.Update.route)
            }
            Self.record("Auth0Contracts4.VerifiableCredentials.Verification.Templates.Delete.route", expected: 3) {
                Benchmark.consume(Auth0Contracts4.VerifiableCredentials.Verification.Templates.Delete.route)
            }
        }
    }
#endif
