#if (os(macOS) || os(Linux)) && !DEBUG
    import Auth0_Contracts_2
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Auth0Contracts2.ConnectionsDirectoryProvisionings.List.route", expected: 3) { Benchmark.consume(Auth0Contracts2.ConnectionsDirectoryProvisionings.List.route) }
            Self.record("Auth0Contracts2.ConnectionsScimConfigurations.List.route", expected: 3) { Benchmark.consume(Auth0Contracts2.ConnectionsScimConfigurations.List.route) }
            Self.record("Auth0Contracts2.CustomDomains.Default.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.CustomDomains.Default.Get.route) }
            Self.record("Auth0Contracts2.CustomDomains.Default.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.CustomDomains.Default.Update.route) }
            Self.record("Auth0Contracts2.CustomDomains.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.CustomDomains.List.route) }
            Self.record("Auth0Contracts2.CustomDomains.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.CustomDomains.Create.route) }
            Self.record("Auth0Contracts2.CustomDomains.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts2.CustomDomains.Get.route) }
            Self.record("Auth0Contracts2.CustomDomains.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts2.CustomDomains.Update.route) }
            Self.record("Auth0Contracts2.CustomDomains.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.CustomDomains.Delete.route) }
            Self.record("Auth0Contracts2.CustomDomains.Test.route", expected: 3) { Benchmark.consume(Auth0Contracts2.CustomDomains.Test.route) }
            Self.record("Auth0Contracts2.CustomDomains.Verify.route", expected: 3) { Benchmark.consume(Auth0Contracts2.CustomDomains.Verify.route) }
            Self.record("Auth0Contracts2.DeviceCredentials.List.route", expected: 3) { Benchmark.consume(Auth0Contracts2.DeviceCredentials.List.route) }
            Self.record("Auth0Contracts2.DeviceCredentials.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts2.DeviceCredentials.Create.route) }
            Self.record("Auth0Contracts2.DeviceCredentials.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts2.DeviceCredentials.Delete.route) }
            Self.record("Auth0Contracts2.EmailTemplates.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EmailTemplates.Create.route) }
            Self.record("Auth0Contracts2.EmailTemplates.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EmailTemplates.Get.route) }
            Self.record("Auth0Contracts2.EmailTemplates.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EmailTemplates.Replace.route) }
            Self.record("Auth0Contracts2.EmailTemplates.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EmailTemplates.Update.route) }
            Self.record("Auth0Contracts2.Emails.Provider.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Emails.Provider.Get.route) }
            Self.record("Auth0Contracts2.Emails.Provider.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Emails.Provider.Create.route) }
            Self.record("Auth0Contracts2.Emails.Provider.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Emails.Provider.Update.route) }
            Self.record("Auth0Contracts2.Emails.Provider.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Emails.Provider.Delete.route) }
            Self.record("Auth0Contracts2.EventStreams.Deliveries.List.route", expected: 3) { Benchmark.consume(Auth0Contracts2.EventStreams.Deliveries.List.route) }
            Self.record("Auth0Contracts2.EventStreams.Deliveries.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts2.EventStreams.Deliveries.Get.route) }
            Self.record("Auth0Contracts2.EventStreams.Redeliver.Run.route", expected: 3) { Benchmark.consume(Auth0Contracts2.EventStreams.Redeliver.Run.route) }
            Self.record("Auth0Contracts2.EventStreams.Redeliver.Update.route", expected: 3) { Benchmark.consume(Auth0Contracts2.EventStreams.Redeliver.Update.route) }
            Self.record("Auth0Contracts2.EventStreams.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EventStreams.List.route) }
            Self.record("Auth0Contracts2.EventStreams.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EventStreams.Create.route) }
            Self.record("Auth0Contracts2.EventStreams.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EventStreams.Get.route) }
            Self.record("Auth0Contracts2.EventStreams.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EventStreams.Update.route) }
            Self.record("Auth0Contracts2.EventStreams.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.EventStreams.Delete.route) }
            Self.record("Auth0Contracts2.EventStreams.Test.route", expected: 3) { Benchmark.consume(Auth0Contracts2.EventStreams.Test.route) }
            Self.record("Auth0Contracts2.Events.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Events.Get.route) }
            Self.record("Auth0Contracts2.Experimentation.Experiments.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Experiments.List.route) }
            Self.record("Auth0Contracts2.Experimentation.Experiments.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Experiments.Create.route) }
            Self.record("Auth0Contracts2.Experimentation.Experiments.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Experiments.Get.route) }
            Self.record("Auth0Contracts2.Experimentation.Experiments.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Experiments.Update.route) }
            Self.record("Auth0Contracts2.Experimentation.Experiments.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Experiments.Delete.route) }
            Self.record("Auth0Contracts2.Experimentation.Experiments.AdvanceRamp.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Experimentation.Experiments.AdvanceRamp.route) }
            Self.record("Auth0Contracts2.Experimentation.Experiments.Validate.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Experimentation.Experiments.Validate.route) }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Variations.List.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Variations.List.route) }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Variations.Create.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Variations.Create.route)
            }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Variations.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Variations.Get.route) }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Variations.Update.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Variations.Update.route)
            }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Variations.Delete.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Variations.Delete.route)
            }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.List.route) }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Create.route) }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Get.route) }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Update.route) }
            Self.record("Auth0Contracts2.Experimentation.FeatureFlags.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.FeatureFlags.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("Auth0Contracts2.Experimentation.Segments.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Segments.List.route) }
            Self.record("Auth0Contracts2.Experimentation.Segments.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Segments.Create.route) }
            Self.record("Auth0Contracts2.Experimentation.Segments.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Segments.Get.route) }
            Self.record("Auth0Contracts2.Experimentation.Segments.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Segments.Update.route) }
            Self.record("Auth0Contracts2.Experimentation.Segments.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Experimentation.Segments.Delete.route) }
            Self.record("Auth0Contracts2.Flows.Vault.Connections.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Vault.Connections.List.route) }
            Self.record("Auth0Contracts2.Flows.Vault.Connections.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Vault.Connections.Create.route) }
            Self.record("Auth0Contracts2.Flows.Vault.Connections.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Vault.Connections.Get.route) }
            Self.record("Auth0Contracts2.Flows.Vault.Connections.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Vault.Connections.Update.route) }
            Self.record("Auth0Contracts2.Flows.Vault.Connections.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Vault.Connections.Delete.route) }
            Self.record("Auth0Contracts2.Flows.Executions.List.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Flows.Executions.List.route) }
            Self.record("Auth0Contracts2.Flows.Executions.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Flows.Executions.Get.route) }
            Self.record("Auth0Contracts2.Flows.Executions.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Flows.Executions.Delete.route) }
            Self.record("Auth0Contracts2.Flows.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.List.route) }
            Self.record("Auth0Contracts2.Flows.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Create.route) }
            Self.record("Auth0Contracts2.Flows.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Get.route) }
            Self.record("Auth0Contracts2.Flows.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Update.route) }
            Self.record("Auth0Contracts2.Flows.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Flows.Delete.route) }
            Self.record("Auth0Contracts2.Forms.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Forms.List.route) }
            Self.record("Auth0Contracts2.Forms.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Forms.Create.route) }
            Self.record("Auth0Contracts2.Forms.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Forms.Get.route) }
            Self.record("Auth0Contracts2.Forms.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Forms.Update.route) }
            Self.record("Auth0Contracts2.Forms.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Forms.Delete.route) }
            Self.record("Auth0Contracts2.Grants.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Grants.List.route) }
            Self.record("Auth0Contracts2.Grants.DeleteQuery.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Grants.DeleteQuery.route) }
            Self.record("Auth0Contracts2.Grants.DeleteId.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Grants.DeleteId.route) }
            Self.record("Auth0Contracts2.Groups.Members.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Groups.Members.Get.route) }
            Self.record("Auth0Contracts2.Groups.Roles.List.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Groups.Roles.List.route) }
            Self.record("Auth0Contracts2.Groups.Roles.Create.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Groups.Roles.Create.route) }
            Self.record("Auth0Contracts2.Groups.Roles.Delete.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Groups.Roles.Delete.route) }
            Self.record("Auth0Contracts2.Groups.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Groups.List.route) }
            Self.record("Auth0Contracts2.Groups.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Groups.Get.route) }
            Self.record("Auth0Contracts2.Groups.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Groups.Delete.route) }
            Self.record("Auth0Contracts2.Guardian.Enrollments.Ticket.Create.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Enrollments.Ticket.Create.route) }
            Self.record("Auth0Contracts2.Guardian.Enrollments.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Enrollments.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Enrollments.Delete.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Enrollments.Delete.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Duo.Settings.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Duo.Settings.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Duo.Settings.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Duo.Settings.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Duo.Settings.Update.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Duo.Settings.Update.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Email.Settings.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Email.Settings.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Email.Settings.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Email.Settings.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Replace.route", expected: 2) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Replace.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Replace.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.SelectedProvider.Replace.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.Settings.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.Settings.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.Settings.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.Settings.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.Templates.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.Templates.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("Auth0Contracts2.Guardian.Factors.Phone.Templates.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Phone.Templates.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Get.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Get.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Replace.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Replace.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Update.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Update.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Replace.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Replace.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Update.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Update.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcmv1.Replace.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcmv1.Replace.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcmv1.Update.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcmv1.Update.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Get.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Get.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Replace.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Replace.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Update.route", expected: 3) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Update.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.SelectedProvider.Get.route", expected: 4) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.SelectedProvider.Get.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.PushNotification.SelectedProvider.Replace.route", expected: 4) {
                Benchmark.consume(Auth0Contracts2.Guardian.Factors.PushNotification.SelectedProvider.Replace.route)
            }
            Self.record("Auth0Contracts2.Guardian.Factors.Sms.Providers.Twilio.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Sms.Providers.Twilio.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Sms.Providers.Twilio.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Sms.Providers.Twilio.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Sms.SelectedProvider.Get.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Sms.SelectedProvider.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Sms.SelectedProvider.Replace.route", expected: 3) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Sms.SelectedProvider.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Sms.Templates.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Sms.Templates.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Sms.Templates.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Sms.Templates.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.List.route) }
            Self.record("Auth0Contracts2.Guardian.Factors.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Factors.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Policies.List.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Policies.List.route) }
            Self.record("Auth0Contracts2.Guardian.Policies.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Policies.Replace.route) }
            Self.record("Auth0Contracts2.Guardian.Settings.Get.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Settings.Get.route) }
            Self.record("Auth0Contracts2.Guardian.Settings.Replace.route", expected: 2) { Benchmark.consume(Auth0Contracts2.Guardian.Settings.Replace.route) }
        }
    }
#endif
