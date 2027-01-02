# google-cloud-monitoring

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Google's Cloud Monitoring API as one typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-cloud-monitoring", branch: "main")`
- `.product(name: "Google CloudMonitoring", package: "google-cloud-monitoring")`
- `.product(name: "Google CloudMonitoring HTTP Client", package: "google-cloud-monitoring")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google CloudMonitoring Test Support", package: "google-cloud-monitoring")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Google CloudMonitoring Generator" generate` writes the files again, and `coverage` in its place lists what is missing.

## Products

- `Google CloudMonitoring` (library)
- `Google CloudMonitoring HTTP Client` (library)
- `Google CloudMonitoring Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_CloudMonitoring

- `Google.CloudMonitoring.API` (typealias)
- `Google.CloudMonitoring.Path` (struct)
- `Google.CloudMonitoring.Path.Folder` (struct)
- `Google.CloudMonitoring.Path.Folder.TimeSeries` (struct)
- `Google.CloudMonitoring.Path.Folders` (struct)
- `Google.CloudMonitoring.Path.Organization` (struct)
- `Google.CloudMonitoring.Path.Organization.TimeSeries` (struct)
- `Google.CloudMonitoring.Path.Organizations` (struct)
- `Google.CloudMonitoring.Path.Parent` (struct)
- `Google.CloudMonitoring.Path.Parent.Service` (struct)
- `Google.CloudMonitoring.Path.Parent.Service.ServiceLevelObjective` (struct)
- `Google.CloudMonitoring.Path.Parent.Service.ServiceLevelObjectives` (struct)
- `Google.CloudMonitoring.Path.Parent.Services` (struct)
- `Google.CloudMonitoring.Path.Project` (struct)
- `Google.CloudMonitoring.Path.Project.Alert` (struct)
- `Google.CloudMonitoring.Path.Project.AlertPolicies` (struct)
- `Google.CloudMonitoring.Path.Project.AlertPolicy` (struct)
- `Google.CloudMonitoring.Path.Project.Alerts` (struct)
- `Google.CloudMonitoring.Path.Project.Group` (struct)
- `Google.CloudMonitoring.Path.Project.Group.Members` (struct)
- `Google.CloudMonitoring.Path.Project.Groups` (struct)
- `Google.CloudMonitoring.Path.Project.MetricDescriptor` (struct)
- `Google.CloudMonitoring.Path.Project.MetricDescriptors` (struct)
- `Google.CloudMonitoring.Path.Project.MonitoredResourceDescriptor` (struct)
- `Google.CloudMonitoring.Path.Project.MonitoredResourceDescriptors` (struct)
- `Google.CloudMonitoring.Path.Project.NotificationChannel` (struct)
- `Google.CloudMonitoring.Path.Project.NotificationChannelDescriptor` (struct)
- `Google.CloudMonitoring.Path.Project.NotificationChannelDescriptors` (struct)
- `Google.CloudMonitoring.Path.Project.NotificationChannels` (struct)
- `Google.CloudMonitoring.Path.Project.Snooze` (struct)
- `Google.CloudMonitoring.Path.Project.Snoozes` (struct)
- `Google.CloudMonitoring.Path.Project.TimeSeries` (struct)
- `Google.CloudMonitoring.Path.Project.UptimeCheckConfig` (struct)
- `Google.CloudMonitoring.Path.Project.UptimeCheckConfigs` (struct)
- `Google.CloudMonitoring.Path.Projects` (struct)
- `Google.CloudMonitoring.Path.UptimeCheckIps` (struct)
- `GoogleCloudMonitoringContracts` (enum)
- `GoogleCloudMonitoringContracts.API` (struct)
- `GoogleCloudMonitoringContracts.API.Folders` (struct)
- `GoogleCloudMonitoringContracts.API.Folders.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries` (struct)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries.Request.ListQuery.AggregationCrossSeriesReducer` (enum)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries.Request.ListQuery.AggregationPerSeriesAligner` (enum)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries.Request.ListQuery.SecondaryAggregationCrossSeriesReducer` (enum)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries.Request.ListQuery.SecondaryAggregationPerSeriesAligner` (enum)
- `GoogleCloudMonitoringContracts.API.Folders.TimeSeries.Request.ListQuery.View` (enum)
- `GoogleCloudMonitoringContracts.API.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Organizations` (struct)
- `GoogleCloudMonitoringContracts.API.Organizations.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries` (struct)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.AggregationCrossSeriesReducer` (enum)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.AggregationPerSeriesAligner` (enum)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.SecondaryAggregationCrossSeriesReducer` (enum)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.SecondaryAggregationPerSeriesAligner` (enum)
- `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.View` (enum)
- `GoogleCloudMonitoringContracts.API.Projects` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Combiner` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Severity` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Combiner` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Severity` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.UpdateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Alerts` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Alerts.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.Alerts.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.Alerts.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Members` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Members.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Members.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Members.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Request.CreateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Request.DeleteQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Replace` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ReplaceQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.LaunchStage` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.MetricKind` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.ValueType` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create.VerificationStatus` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.DeleteQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetVerificationCode` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update.VerificationStatus` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.UpdateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Verify` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.Request.CollectdTimeSeries` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Snoozes` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Snoozes.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Update` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.UpdateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.CreateService` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.AggregationCrossSeriesReducer` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.AggregationPerSeriesAligner` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.SecondaryAggregationCrossSeriesReducer` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.SecondaryAggregationPerSeriesAligner` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.View` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Query` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.CheckerType` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.SelectedRegions` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update` (struct)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.CheckerType` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.SelectedRegions` (enum)
- `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.UpdateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Services` (struct)
- `GoogleCloudMonitoringContracts.API.Services.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Services.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Services.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Services.Request.CreateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Services.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Services.Request.Update` (struct)
- `GoogleCloudMonitoringContracts.API.Services.Request.UpdateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives` (struct)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request` (enum)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create` (struct)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create.CalendarPeriod` (enum)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.CreateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery.View` (enum)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery` (struct)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery.View` (enum)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update` (struct)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update.CalendarPeriod` (enum)
- `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.UpdateQuery` (struct)
- `GoogleCloudMonitoringContracts.API.UptimeCheckIps` (struct)
- `GoogleCloudMonitoringContracts.API.UptimeCheckIps.Interface` (protocol)
- `GoogleCloudMonitoringContracts.API.UptimeCheckIps.Request` (enum)
- `GoogleCloudMonitoringContracts.API.UptimeCheckIps.Request.ListQuery` (struct)

### Google_CloudMonitoring_Test_Support

- `GoogleCloudMonitoringContracts.API.Laws` (enum)

### Google_CloudMonitoring_Types

- `Google.CloudMonitoring` (enum)
- `Google.CloudMonitoring.Aggregation` (struct)
- `Google.CloudMonitoring.Aggregation.CrossSeriesReducer` (enum)
- `Google.CloudMonitoring.Aggregation.PerSeriesAligner` (enum)
- `Google.CloudMonitoring.Alert` (struct)
- `Google.CloudMonitoring.Alert.State` (enum)
- `Google.CloudMonitoring.AlertPolicy` (struct)
- `Google.CloudMonitoring.AlertPolicy.Combiner` (enum)
- `Google.CloudMonitoring.AlertPolicy.Severity` (enum)
- `Google.CloudMonitoring.AlertStrategy` (struct)
- `Google.CloudMonitoring.AlertStrategy.NotificationPrompts` (enum)
- `Google.CloudMonitoring.AppEngine` (struct)
- `Google.CloudMonitoring.BasicAuthentication` (struct)
- `Google.CloudMonitoring.BasicService` (struct)
- `Google.CloudMonitoring.BasicSli` (struct)
- `Google.CloudMonitoring.BooleanTest` (struct)
- `Google.CloudMonitoring.BucketOptions` (struct)
- `Google.CloudMonitoring.CloudEndpoints` (struct)
- `Google.CloudMonitoring.CloudFunctionV2Target` (struct)
- `Google.CloudMonitoring.CloudRun` (struct)
- `Google.CloudMonitoring.ClusterIstio` (struct)
- `Google.CloudMonitoring.CollectdPayload` (struct)
- `Google.CloudMonitoring.CollectdPayloadError` (struct)
- `Google.CloudMonitoring.CollectdValue` (struct)
- `Google.CloudMonitoring.CollectdValue.DataSourceType` (enum)
- `Google.CloudMonitoring.CollectdValueError` (struct)
- `Google.CloudMonitoring.Condition` (struct)
- `Google.CloudMonitoring.ContentMatcher` (struct)
- `Google.CloudMonitoring.ContentMatcher.Matcher` (enum)
- `Google.CloudMonitoring.CreateCollectdTimeSeriesResponse` (struct)
- `Google.CloudMonitoring.CreateTimeSeriesSummary` (struct)
- `Google.CloudMonitoring.Criteria` (struct)
- `Google.CloudMonitoring.Daily` (struct)
- `Google.CloudMonitoring.Distribution` (struct)
- `Google.CloudMonitoring.DistributionCut` (struct)
- `Google.CloudMonitoring.Documentation` (struct)
- `Google.CloudMonitoring.ErrorCategory` (struct)
- `Google.CloudMonitoring.Exemplar` (struct)
- `Google.CloudMonitoring.ExplicitBuckets` (struct)
- `Google.CloudMonitoring.ExponentialBuckets` (struct)
- `Google.CloudMonitoring.Failure` (enum)
- `Google.CloudMonitoring.Failure.Explanation` (struct)
- `Google.CloudMonitoring.Failure.Refusal` (struct)
- `Google.CloudMonitoring.Failure.Refusal.Body` (typealias)
- `Google.CloudMonitoring.Failure.Refusal.Buffer` (typealias)
- `Google.CloudMonitoring.Failure.Refusal.Failure` (typealias)
- `Google.CloudMonitoring.Failure.Refusal.Input` (typealias)
- `Google.CloudMonitoring.Failure.Refusal.Output` (typealias)
- `Google.CloudMonitoring.ForecastOptions` (struct)
- `Google.CloudMonitoring.GetNotificationChannelVerificationCodeResponse` (struct)
- `Google.CloudMonitoring.GkeNamespace` (struct)
- `Google.CloudMonitoring.GkeService` (struct)
- `Google.CloudMonitoring.GkeWorkload` (struct)
- `Google.CloudMonitoring.Group` (struct)
- `Google.CloudMonitoring.Hourly` (struct)
- `Google.CloudMonitoring.HttpCheck` (struct)
- `Google.CloudMonitoring.HttpCheck.ContentType` (enum)
- `Google.CloudMonitoring.HttpCheck.RequestMethod` (enum)
- `Google.CloudMonitoring.InternalChecker` (struct)
- `Google.CloudMonitoring.InternalChecker.State` (enum)
- `Google.CloudMonitoring.IstioCanonicalService` (struct)
- `Google.CloudMonitoring.JsonPathMatcher` (struct)
- `Google.CloudMonitoring.JsonPathMatcher.JsonMatcher` (enum)
- `Google.CloudMonitoring.LabelDescriptor` (struct)
- `Google.CloudMonitoring.LabelDescriptor.ValueType` (enum)
- `Google.CloudMonitoring.LabelValue` (struct)
- `Google.CloudMonitoring.LatencyCriteria` (struct)
- `Google.CloudMonitoring.LinearBuckets` (struct)
- `Google.CloudMonitoring.Link` (struct)
- `Google.CloudMonitoring.ListAlertPoliciesResponse` (struct)
- `Google.CloudMonitoring.ListAlertsResponse` (struct)
- `Google.CloudMonitoring.ListGroupMembersResponse` (struct)
- `Google.CloudMonitoring.ListGroupsResponse` (struct)
- `Google.CloudMonitoring.ListMetricDescriptorsResponse` (struct)
- `Google.CloudMonitoring.ListMonitoredResourceDescriptorsResponse` (struct)
- `Google.CloudMonitoring.ListNotificationChannelDescriptorsResponse` (struct)
- `Google.CloudMonitoring.ListNotificationChannelsResponse` (struct)
- `Google.CloudMonitoring.ListServiceLevelObjectivesResponse` (struct)
- `Google.CloudMonitoring.ListServicesResponse` (struct)
- `Google.CloudMonitoring.ListSnoozesResponse` (struct)
- `Google.CloudMonitoring.ListTimeSeriesResponse` (struct)
- `Google.CloudMonitoring.ListUptimeCheckConfigsResponse` (struct)
- `Google.CloudMonitoring.ListUptimeCheckIpsResponse` (struct)
- `Google.CloudMonitoring.LogMatch` (struct)
- `Google.CloudMonitoring.LogMetadata` (struct)
- `Google.CloudMonitoring.MeshIstio` (struct)
- `Google.CloudMonitoring.Metric` (struct)
- `Google.CloudMonitoring.MetricAbsence` (struct)
- `Google.CloudMonitoring.MetricDescriptor` (struct)
- `Google.CloudMonitoring.MetricDescriptor.LaunchStage` (enum)
- `Google.CloudMonitoring.MetricDescriptor.MetricKind` (enum)
- `Google.CloudMonitoring.MetricDescriptor.ValueType` (enum)
- `Google.CloudMonitoring.MetricDescriptorMetadata` (struct)
- `Google.CloudMonitoring.MetricDescriptorMetadata.LaunchStage` (enum)
- `Google.CloudMonitoring.MetricDescriptorMetadata.TimeSeriesResourceHierarchyLevel` (enum)
- `Google.CloudMonitoring.MetricRange` (struct)
- `Google.CloudMonitoring.MetricThreshold` (struct)
- `Google.CloudMonitoring.MetricThreshold.Comparison` (enum)
- `Google.CloudMonitoring.MetricThreshold.EvaluationMissingData` (enum)
- `Google.CloudMonitoring.Minutes` (struct)
- `Google.CloudMonitoring.MonitoredResource` (struct)
- `Google.CloudMonitoring.MonitoredResourceDescriptor` (struct)
- `Google.CloudMonitoring.MonitoredResourceDescriptor.LaunchStage` (enum)
- `Google.CloudMonitoring.MonitoredResourceMetadata` (struct)
- `Google.CloudMonitoring.MonitoringQueryLanguageCondition` (struct)
- `Google.CloudMonitoring.MonitoringQueryLanguageCondition.EvaluationMissingData` (enum)
- `Google.CloudMonitoring.MutationRecord` (struct)
- `Google.CloudMonitoring.NotificationChannel` (struct)
- `Google.CloudMonitoring.NotificationChannel.VerificationStatus` (enum)
- `Google.CloudMonitoring.NotificationChannelDescriptor` (struct)
- `Google.CloudMonitoring.NotificationChannelDescriptor.LaunchStage` (enum)
- `Google.CloudMonitoring.NotificationChannelDescriptor.SupportedTiers` (enum)
- `Google.CloudMonitoring.NotificationChannelStrategy` (struct)
- `Google.CloudMonitoring.NotificationRateLimit` (struct)
- `Google.CloudMonitoring.PerformanceThreshold` (struct)
- `Google.CloudMonitoring.PingConfig` (struct)
- `Google.CloudMonitoring.Point` (struct)
- `Google.CloudMonitoring.PointData` (struct)
- `Google.CloudMonitoring.PolicySnapshot` (struct)
- `Google.CloudMonitoring.PolicySnapshot.Severity` (enum)
- `Google.CloudMonitoring.PrometheusQueryLanguageCondition` (struct)
- `Google.CloudMonitoring.QueryTimeSeriesResponse` (struct)
- `Google.CloudMonitoring.Range` (struct)
- `Google.CloudMonitoring.RequestBasedSli` (struct)
- `Google.CloudMonitoring.ResourceGroup` (struct)
- `Google.CloudMonitoring.ResourceGroup.ResourceType` (enum)
- `Google.CloudMonitoring.ResponseStatusCode` (struct)
- `Google.CloudMonitoring.ResponseStatusCode.StatusClass` (enum)
- `Google.CloudMonitoring.RowCountTest` (struct)
- `Google.CloudMonitoring.RowCountTest.Comparison` (enum)
- `Google.CloudMonitoring.Service` (struct)
- `Google.CloudMonitoring.ServiceAgentAuthentication` (struct)
- `Google.CloudMonitoring.ServiceAgentAuthentication.TypeValue` (enum)
- `Google.CloudMonitoring.ServiceLevelIndicator` (struct)
- `Google.CloudMonitoring.ServiceLevelObjective` (struct)
- `Google.CloudMonitoring.ServiceLevelObjective.CalendarPeriod` (enum)
- `Google.CloudMonitoring.Snooze` (struct)
- `Google.CloudMonitoring.SqlCondition` (struct)
- `Google.CloudMonitoring.Status` (struct)
- `Google.CloudMonitoring.SyntheticMonitorTarget` (struct)
- `Google.CloudMonitoring.TcpCheck` (struct)
- `Google.CloudMonitoring.Telemetry` (struct)
- `Google.CloudMonitoring.TimeInterval` (struct)
- `Google.CloudMonitoring.TimeOfDay` (struct)
- `Google.CloudMonitoring.TimeSeries` (struct)
- `Google.CloudMonitoring.TimeSeries.MetricKind` (enum)
- `Google.CloudMonitoring.TimeSeries.ValueType` (enum)
- `Google.CloudMonitoring.TimeSeriesData` (struct)
- `Google.CloudMonitoring.TimeSeriesDescriptor` (struct)
- `Google.CloudMonitoring.TimeSeriesRatio` (struct)
- `Google.CloudMonitoring.Trigger` (struct)
- `Google.CloudMonitoring.TypedValue` (struct)
- `Google.CloudMonitoring.UptimeCheckConfig` (struct)
- `Google.CloudMonitoring.UptimeCheckConfig.CheckerType` (enum)
- `Google.CloudMonitoring.UptimeCheckConfig.SelectedRegions` (enum)
- `Google.CloudMonitoring.UptimeCheckIp` (struct)
- `Google.CloudMonitoring.UptimeCheckIp.Region` (enum)
- `Google.CloudMonitoring.ValueDescriptor` (struct)
- `Google.CloudMonitoring.ValueDescriptor.MetricKind` (enum)
- `Google.CloudMonitoring.ValueDescriptor.ValueType` (enum)
- `Google.CloudMonitoring.ValueRange` (struct)
- `Google.CloudMonitoring.WindowsBasedSli` (struct)

## Operations

### `GoogleCloudMonitoringContracts.API.Folders.TimeSeries`

- `list(folderId:_:)`: `GET /v3/folders/{folderId}/timeSeries`

### `GoogleCloudMonitoringContracts.API.Organizations.TimeSeries`

- `list(organizationId:_:)`: `GET /v3/organizations/{organizationId}/timeSeries`

### `GoogleCloudMonitoringContracts.API.Projects`

- `collectdTimeSeries(projectId:_:)`: `POST /v3/projects/{projectId}/collectdTimeSeries`

### `GoogleCloudMonitoringContracts.API.Projects.AlertPolicies`

- `list(projectId:_:)`: `GET /v3/projects/{projectId}/alertPolicies`
- `create(projectId:_:)`: `POST /v3/projects/{projectId}/alertPolicies`
- `get(projectId:alertPolicyId:)`: `GET /v3/projects/{projectId}/alertPolicies/{alertPolicyId}`
- `update(projectId:alertPolicyId:_:_:)`: `PATCH /v3/projects/{projectId}/alertPolicies/{alertPolicyId}`
- `delete(projectId:alertPolicyId:)`: `DELETE /v3/projects/{projectId}/alertPolicies/{alertPolicyId}`

### `GoogleCloudMonitoringContracts.API.Projects.Alerts`

- `get(projectId:alertId:)`: `GET /v3/projects/{projectId}/alerts/{alertId}`
- `list(projectId:_:)`: `GET /v3/projects/{projectId}/alerts`

### `GoogleCloudMonitoringContracts.API.Projects.Groups`

- `list(projectId:_:)`: `GET /v3/projects/{projectId}/groups`
- `create(projectId:_:_:)`: `POST /v3/projects/{projectId}/groups`
- `get(projectId:groupId:)`: `GET /v3/projects/{projectId}/groups/{groupId}`
- `replace(projectId:groupId:_:_:)`: `PUT /v3/projects/{projectId}/groups/{groupId}`
- `delete(projectId:groupId:_:)`: `DELETE /v3/projects/{projectId}/groups/{groupId}`

### `GoogleCloudMonitoringContracts.API.Projects.Groups.Members`

- `list(projectId:groupId:_:)`: `GET /v3/projects/{projectId}/groups/{groupId}/members`

### `GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors`

- `list(projectId:_:)`: `GET /v3/projects/{projectId}/metricDescriptors`
- `create(projectId:_:)`: `POST /v3/projects/{projectId}/metricDescriptors`
- `get(projectId:name:)`: `GET /v3/projects/{projectId}/metricDescriptors/{name}`
- `delete(projectId:name:)`: `DELETE /v3/projects/{projectId}/metricDescriptors/{name}`

### `GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors`

- `get(projectId:name:)`: `GET /v3/projects/{projectId}/monitoredResourceDescriptors/{name}`
- `list(projectId:_:)`: `GET /v3/projects/{projectId}/monitoredResourceDescriptors`

### `GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors`

- `get(projectId:notificationChannelDescriptorId:)`: `GET /v3/projects/{projectId}/notificationChannelDescriptors/{notificationChannelDescriptorId}`
- `list(projectId:_:)`: `GET /v3/projects/{projectId}/notificationChannelDescriptors`

### `GoogleCloudMonitoringContracts.API.Projects.NotificationChannels`

- `getVerificationCode(projectId:notificationChannelId:_:)`: `POST /v3/projects/{projectId}/notificationChannels/{notificationChannelId}:getVerificationCode`
- `sendVerificationCode(projectId:notificationChannelId:_:)`: `POST /v3/projects/{projectId}/notificationChannels/{notificationChannelId}:sendVerificationCode`
- `verify(projectId:notificationChannelId:_:)`: `POST /v3/projects/{projectId}/notificationChannels/{notificationChannelId}:verify`
- `list(projectId:_:)`: `GET /v3/projects/{projectId}/notificationChannels`
- `create(projectId:_:)`: `POST /v3/projects/{projectId}/notificationChannels`
- `get(projectId:notificationChannelId:)`: `GET /v3/projects/{projectId}/notificationChannels/{notificationChannelId}`
- `update(projectId:notificationChannelId:_:_:)`: `PATCH /v3/projects/{projectId}/notificationChannels/{notificationChannelId}`
- `delete(projectId:notificationChannelId:_:)`: `DELETE /v3/projects/{projectId}/notificationChannels/{notificationChannelId}`

### `GoogleCloudMonitoringContracts.API.Projects.Snoozes`

- `list(projectId:_:)`: `GET /v3/projects/{projectId}/snoozes`
- `create(projectId:_:)`: `POST /v3/projects/{projectId}/snoozes`
- `get(projectId:snoozeId:)`: `GET /v3/projects/{projectId}/snoozes/{snoozeId}`
- `update(projectId:snoozeId:_:_:)`: `PATCH /v3/projects/{projectId}/snoozes/{snoozeId}`

### `GoogleCloudMonitoringContracts.API.Projects.TimeSeries`

- `list(projectId:_:)`: `GET /v3/projects/{projectId}/timeSeries`
- `create(projectId:_:)`: `POST /v3/projects/{projectId}/timeSeries`
- `createService(projectId:_:)`: `POST /v3/projects/{projectId}/timeSeries:createService`
- `query(projectId:_:)`: `POST /v3/projects/{projectId}/timeSeries:query`

### `GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs`

- `list(projectId:_:)`: `GET /v3/projects/{projectId}/uptimeCheckConfigs`
- `create(projectId:_:)`: `POST /v3/projects/{projectId}/uptimeCheckConfigs`
- `get(projectId:uptimeCheckConfigId:)`: `GET /v3/projects/{projectId}/uptimeCheckConfigs/{uptimeCheckConfigId}`
- `update(projectId:uptimeCheckConfigId:_:_:)`: `PATCH /v3/projects/{projectId}/uptimeCheckConfigs/{uptimeCheckConfigId}`
- `delete(projectId:uptimeCheckConfigId:)`: `DELETE /v3/projects/{projectId}/uptimeCheckConfigs/{uptimeCheckConfigId}`

### `GoogleCloudMonitoringContracts.API.Services`

- `list(parentType:parentId:_:)`: `GET /v3/{parentType}/{parentId}/services`
- `create(parentType:parentId:_:_:)`: `POST /v3/{parentType}/{parentId}/services`
- `get(parentType:parentId:serviceId:)`: `GET /v3/{parentType}/{parentId}/services/{serviceId}`
- `update(parentType:parentId:serviceId:_:_:)`: `PATCH /v3/{parentType}/{parentId}/services/{serviceId}`
- `delete(parentType:parentId:serviceId:)`: `DELETE /v3/{parentType}/{parentId}/services/{serviceId}`

### `GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives`

- `list(parentType:parentId:serviceId:_:)`: `GET /v3/{parentType}/{parentId}/services/{serviceId}/serviceLevelObjectives`
- `create(parentType:parentId:serviceId:_:_:)`: `POST /v3/{parentType}/{parentId}/services/{serviceId}/serviceLevelObjectives`
- `get(parentType:parentId:serviceId:serviceLevelObjectiveId:_:)`: `GET /v3/{parentType}/{parentId}/services/{serviceId}/serviceLevelObjectives/{serviceLevelObjectiveId}`
- `update(parentType:parentId:serviceId:serviceLevelObjectiveId:_:_:)`: `PATCH /v3/{parentType}/{parentId}/services/{serviceId}/serviceLevelObjectives/{serviceLevelObjectiveId}`
- `delete(parentType:parentId:serviceId:serviceLevelObjectiveId:)`: `DELETE /v3/{parentType}/{parentId}/services/{serviceId}/serviceLevelObjectives/{serviceLevelObjectiveId}`

### `GoogleCloudMonitoringContracts.API.UptimeCheckIps`

- `list(_:)`: `GET /v3/uptimeCheckIps`

## Laws

- `Google.CloudMonitoring.API.Laws.reads(_:)`

## Left out

- `Type`, `Field`, `Option`, `SourceContext`, `OperationMetadata`, `SpanContext` and `DroppedLabels`: the description declares these messages, and no operation takes or gives them by name. An exemplar's attachments are read as open JSON.
- The queries of the Monitoring Query Language are sent and read as the description gives them; the language itself has no type here.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/monitoring.v3.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/monitoring.v3.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.
