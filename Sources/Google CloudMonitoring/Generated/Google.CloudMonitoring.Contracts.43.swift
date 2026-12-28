public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct Group: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let groupId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func group(_ groupId: String) -> Google.CloudMonitoring.Path.Project.Group { .init(contract: contract, projectId: projectId, groupId: groupId) }
}

extension Google.CloudMonitoring.Path.Project.Group {
    public func get() async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group { try await self.contract.projects.groups.get(projectId: self.projectId, groupId: self.groupId) }

    public func replace(
        _ query: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ReplaceQuery,
        _ request: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Replace
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group {
        try await self.contract.projects.groups.replace(projectId: self.projectId, groupId: self.groupId, query, request)
    }

    public func delete(recursive: Bool? = nil) async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.projects.groups.delete(projectId: self.projectId, groupId: self.groupId, GoogleCloudMonitoringContracts.API.Projects.Groups.Request.DeleteQuery(recursive: recursive))
    }
}
