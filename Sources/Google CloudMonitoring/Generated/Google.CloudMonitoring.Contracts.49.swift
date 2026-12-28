public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct Snooze: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let snoozeId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func snooze(_ snoozeId: String) -> Google.CloudMonitoring.Path.Project.Snooze { .init(contract: contract, projectId: projectId, snoozeId: snoozeId) }
}

extension Google.CloudMonitoring.Path.Project.Snooze {
    public func get() async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Snooze {
        try await self.contract.projects.snoozes.get(projectId: self.projectId, snoozeId: self.snoozeId)
    }

    public func update(
        _ query: GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.UpdateQuery,
        _ request: GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Update
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Snooze {
        try await self.contract.projects.snoozes.update(projectId: self.projectId, snoozeId: self.snoozeId, query, request)
    }
}
