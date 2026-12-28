# google-cloud-monitoring

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Google's Cloud Monitoring API as one typed Swift interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-cloud-monitoring", branch: "main")`
- `.product(name: "Google CloudMonitoring", package: "google-cloud-monitoring")`
- `.product(name: "Google CloudMonitoring HTTP Client", package: "google-cloud-monitoring")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google CloudMonitoring Test Support", package: "google-cloud-monitoring")`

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

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/monitoring.v3.json`](https://github.com/googleapis/discovery-artifact-manager/blob/cd22e271ccf49cf7b237ed6b74b357069da70b12/discoveries/monitoring.v3.json) of googleapis/discovery-artifact-manager, revision 20260129, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google CloudMonitoring Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
