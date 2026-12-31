public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct MetricDescriptor: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let name: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func metricDescriptor(_ name: String) -> Google.CloudMonitoring.Path.Project.MetricDescriptor { .init(contract: contract, projectId: projectId, name: name) }
}

extension Google.CloudMonitoring.Path.Project.MetricDescriptor {
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.MetricDescriptor {
        try await self.contract.projects.metricDescriptors.get(
            projectId: self.projectId,
            name: self.name,
            GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.CloudMonitoring.Failure) { try await self.contract.projects.metricDescriptors.delete(projectId: self.projectId, name: self.name) }
}
