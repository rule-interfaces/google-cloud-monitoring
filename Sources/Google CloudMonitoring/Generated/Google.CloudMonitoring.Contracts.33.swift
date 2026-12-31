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
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListGroupsResponse {
        try await self.contract.projects.groups.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ListQuery(
                ancestorsOfGroup: ancestorsOfGroup,
                childrenOfGroup: childrenOfGroup,
                descendantsOfGroup: descendantsOfGroup,
                pageSize: pageSize,
                pageToken: pageToken,
                fields: fields
            )
        )
    }

    public func create(
        validateOnly: Bool? = nil,
        fields: String? = nil,
        displayName: String? = nil,
        filter: String? = nil,
        isCluster: Bool? = nil,
        name: String? = nil,
        parentName: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group {
        try await self.contract.projects.groups.create(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.Groups.Request.CreateQuery(validateOnly: validateOnly, fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Create(displayName: displayName, filter: filter, isCluster: isCluster, name: name, parentName: parentName)
        )
    }
}
