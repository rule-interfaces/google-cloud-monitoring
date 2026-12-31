public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct MetricDescriptors: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var metricDescriptors: Google.CloudMonitoring.Path.Project.MetricDescriptors { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.MetricDescriptors {
    public func list(
        activeOnly: Bool? = nil,
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListMetricDescriptorsResponse {
        try await self.contract.projects.metricDescriptors.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.ListQuery(activeOnly: activeOnly, filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        description: String? = nil,
        displayName: String? = nil,
        labels: [Google.CloudMonitoring.LabelDescriptor]? = nil,
        launchStage: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.LaunchStage? = nil,
        metadata: Google.CloudMonitoring.MetricDescriptorMetadata? = nil,
        metricKind: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.MetricKind? = nil,
        monitoredResourceTypes: [String]? = nil,
        name: String? = nil,
        type: String? = nil,
        unit: String? = nil,
        valueType: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.ValueType? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.MetricDescriptor {
        try await self.contract.projects.metricDescriptors.create(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.CreateQuery(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create(
                description: description,
                displayName: displayName,
                labels: labels,
                launchStage: launchStage,
                metadata: metadata,
                metricKind: metricKind,
                monitoredResourceTypes: monitoredResourceTypes,
                name: name,
                type: type,
                unit: unit,
                valueType: valueType
            )
        )
    }
}
