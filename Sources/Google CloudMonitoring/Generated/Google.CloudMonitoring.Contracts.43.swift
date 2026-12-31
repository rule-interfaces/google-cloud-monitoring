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
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group {
        try await self.contract.projects.groups.get(projectId: self.projectId, groupId: self.groupId, GoogleCloudMonitoringContracts.API.Projects.Groups.Request.GetQuery(fields: fields))
    }

    public func replace(
        validateOnly: Bool? = nil,
        fields: String? = nil,
        displayName: String? = nil,
        filter: String? = nil,
        isCluster: Bool? = nil,
        name: String? = nil,
        parentName: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group {
        try await self.contract.projects.groups.replace(
            projectId: self.projectId,
            groupId: self.groupId,
            GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ReplaceQuery(validateOnly: validateOnly, fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Replace(displayName: displayName, filter: filter, isCluster: isCluster, name: name, parentName: parentName)
        )
    }

    public func delete(recursive: Bool? = nil) async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.projects.groups.delete(projectId: self.projectId, groupId: self.groupId, GoogleCloudMonitoringContracts.API.Projects.Groups.Request.DeleteQuery(recursive: recursive))
    }
}
