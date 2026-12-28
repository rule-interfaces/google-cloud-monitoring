public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct Groups: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var groups: Google.CloudMonitoring.Path.Project.Groups { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.Groups {
    public func list(
        ancestorsOfGroup: String? = nil,
        childrenOfGroup: String? = nil,
        descendantsOfGroup: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListGroupsResponse {
        try await self.contract.projects.groups.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ListQuery(
                ancestorsOfGroup: ancestorsOfGroup,
                childrenOfGroup: childrenOfGroup,
                descendantsOfGroup: descendantsOfGroup,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }

    public func create(
        _ query: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.CreateQuery,
        _ request: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Create
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group {
        try await self.contract.projects.groups.create(projectId: self.projectId, query, request)
    }
}
