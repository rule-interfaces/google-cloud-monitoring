#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_CloudMonitoring
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleCloudMonitoringContracts.API.Folders.TimeSeries.List.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Folders.TimeSeries.List.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Create.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Get.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Get.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Update.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Update.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Delete.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Delete.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Alerts.Get.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Alerts.Get.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Alerts.List.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Alerts.List.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Groups.Members.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Groups.Members.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Groups.List.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Groups.List.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Groups.Create.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Groups.Create.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Groups.Get.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Groups.Get.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Groups.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Groups.Replace.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Groups.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Groups.Delete.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Create.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Get.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Get.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Delete.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Delete.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.Get.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.Get.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Get.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Get.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Create.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Get.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Get.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Update.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Update.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Delete.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Delete.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.GetVerificationCode.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.GetVerificationCode.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.SendVerificationCode.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.SendVerificationCode.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Verify.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Verify.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Snoozes.List.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Snoozes.List.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Snoozes.Create.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Create.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Snoozes.Get.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Get.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.Snoozes.Update.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Update.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.TimeSeries.List.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.List.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Create.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Create.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.TimeSeries.CreateService.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.CreateService.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Query.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Query.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Create.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Get.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Get.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Update.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Update.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Delete.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Delete.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Projects.CollectdTimeSeries.route", expected: 3) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Projects.CollectdTimeSeries.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.List.route", expected: 4) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.List.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Create.route", expected: 4) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Create.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Get.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Update.route", expected: 4) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Update.route)
            }
            Self.record("GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Delete.route", expected: 4) {
                Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Delete.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleCloudMonitoringContracts.API.Services.List.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.List.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Services.Create.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.Create.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Services.Get.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.Get.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Services.Update.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.Update.route) }
            Self.record("GoogleCloudMonitoringContracts.API.Services.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudMonitoringContracts.API.Services.Delete.route) }
            Self.record("GoogleCloudMonitoringContracts.API.UptimeCheckIps.List.route", expected: 2) { Benchmark.consume(GoogleCloudMonitoringContracts.API.UptimeCheckIps.List.route) }
        }
    }
#endif
