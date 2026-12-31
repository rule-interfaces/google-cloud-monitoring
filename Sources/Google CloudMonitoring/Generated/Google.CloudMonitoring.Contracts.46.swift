public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct MonitoredResourceDescriptor: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let name: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func monitoredResourceDescriptor(_ name: String) -> Google.CloudMonitoring.Path.Project.MonitoredResourceDescriptor { .init(contract: contract, projectId: projectId, name: name) }
}

extension Google.CloudMonitoring.Path.Project.MonitoredResourceDescriptor {
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.MonitoredResourceDescriptor {
        try await self.contract.projects.monitoredResourceDescriptors.get(
            projectId: self.projectId,
            name: self.name,
            GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors.Request.GetQuery(fields: fields)
        )
    }
}
