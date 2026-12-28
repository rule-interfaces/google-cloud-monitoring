public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct UptimeCheckConfig: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let uptimeCheckConfigId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func uptimeCheckConfig(_ uptimeCheckConfigId: String) -> Google.CloudMonitoring.Path.Project.UptimeCheckConfig {
        .init(contract: contract, projectId: projectId, uptimeCheckConfigId: uptimeCheckConfigId)
    }
}

extension Google.CloudMonitoring.Path.Project.UptimeCheckConfig {
    public func get() async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.UptimeCheckConfig {
        try await self.contract.projects.uptimeCheckConfigs.get(projectId: self.projectId, uptimeCheckConfigId: self.uptimeCheckConfigId)
    }

    public func update(
        _ query: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.UpdateQuery,
        _ request: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.UptimeCheckConfig {
        try await self.contract.projects.uptimeCheckConfigs.update(projectId: self.projectId, uptimeCheckConfigId: self.uptimeCheckConfigId, query, request)
    }

    public func delete() async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.projects.uptimeCheckConfigs.delete(projectId: self.projectId, uptimeCheckConfigId: self.uptimeCheckConfigId)
    }
}
