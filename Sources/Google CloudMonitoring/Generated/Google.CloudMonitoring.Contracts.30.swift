public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path {
    public struct Project: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path {
    public func project(_ projectId: String) -> Google.CloudMonitoring.Path.Project { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project {
    public func collectdTimeSeries(
        fields: String? = nil,
        collectdPayloads: [Google.CloudMonitoring.CollectdPayload]? = nil,
        collectdVersion: String? = nil,
        resource: Google.CloudMonitoring.MonitoredResource? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.CreateCollectdTimeSeriesResponse {
        try await self.contract.projects.collectdTimeSeries(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.Request.CollectdTimeSeriesQuery(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.Request.CollectdTimeSeries(collectdPayloads: collectdPayloads, collectdVersion: collectdVersion, resource: resource)
        )
    }
}
