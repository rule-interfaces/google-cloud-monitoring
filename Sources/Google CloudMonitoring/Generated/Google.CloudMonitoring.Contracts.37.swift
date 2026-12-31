public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct NotificationChannels: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var notificationChannels: Google.CloudMonitoring.Path.Project.NotificationChannels { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.NotificationChannels {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListNotificationChannelsResponse {
        try await self.contract.projects.notificationChannels.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
        description: String? = nil,
        displayName: String? = nil,
        enabled: Bool? = nil,
        labels: [String: String]? = nil,
        mutationRecords: [Google.CloudMonitoring.MutationRecord]? = nil,
        name: String? = nil,
        type: String? = nil,
        userLabels: [String: String]? = nil,
        verificationStatus: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create.VerificationStatus? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannel {
        try await self.contract.projects.notificationChannels.create(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.CreateQuery(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create(
                creationRecord: creationRecord,
                description: description,
                displayName: displayName,
                enabled: enabled,
                labels: labels,
                mutationRecords: mutationRecords,
                name: name,
                type: type,
                userLabels: userLabels,
                verificationStatus: verificationStatus
            )
        )
    }
}
