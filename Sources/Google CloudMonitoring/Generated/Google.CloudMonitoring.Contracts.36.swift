public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct NotificationChannelDescriptors: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var notificationChannelDescriptors: Google.CloudMonitoring.Path.Project.NotificationChannelDescriptors { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.NotificationChannelDescriptors {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListNotificationChannelDescriptorsResponse {
        try await self.contract.projects.notificationChannelDescriptors.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
