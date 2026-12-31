public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct Snoozes: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var snoozes: Google.CloudMonitoring.Path.Project.Snoozes { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.Snoozes {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListSnoozesResponse {
        try await self.contract.projects.snoozes.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        criteria: Google.CloudMonitoring.Criteria? = nil,
        displayName: String? = nil,
        interval: Google.CloudMonitoring.TimeInterval? = nil,
        name: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Snooze {
        try await self.contract.projects.snoozes.create(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.CreateQuery(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Create(criteria: criteria, displayName: displayName, interval: interval, name: name)
        )
    }
}
