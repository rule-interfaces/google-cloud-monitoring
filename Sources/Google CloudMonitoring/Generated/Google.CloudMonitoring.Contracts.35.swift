public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct MonitoredResourceDescriptors: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var monitoredResourceDescriptors: Google.CloudMonitoring.Path.Project.MonitoredResourceDescriptors { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.MonitoredResourceDescriptors {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListMonitoredResourceDescriptorsResponse {
        try await self.contract.projects.monitoredResourceDescriptors.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
