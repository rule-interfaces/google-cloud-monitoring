public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct NotificationChannelDescriptor: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let notificationChannelDescriptorId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func notificationChannelDescriptor(_ notificationChannelDescriptorId: String) -> Google.CloudMonitoring.Path.Project.NotificationChannelDescriptor {
        .init(contract: contract, projectId: projectId, notificationChannelDescriptorId: notificationChannelDescriptorId)
    }
}

extension Google.CloudMonitoring.Path.Project.NotificationChannelDescriptor {
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannelDescriptor {
        try await self.contract.projects.notificationChannelDescriptors.get(
            projectId: self.projectId,
            notificationChannelDescriptorId: self.notificationChannelDescriptorId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request.GetQuery(fields: fields)
        )
    }
}
