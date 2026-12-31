public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339
public import JSON

extension Google.CloudMonitoring.Path.Project {
    public struct NotificationChannel: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let notificationChannelId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func notificationChannel(_ notificationChannelId: String) -> Google.CloudMonitoring.Path.Project.NotificationChannel {
        .init(contract: contract, projectId: projectId, notificationChannelId: notificationChannelId)
    }
}

extension Google.CloudMonitoring.Path.Project.NotificationChannel {
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannel {
        try await self.contract.projects.notificationChannels.get(
            projectId: self.projectId,
            notificationChannelId: self.notificationChannelId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        verificationStatus: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update.VerificationStatus? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannel {
        try await self.contract.projects.notificationChannels.update(
            projectId: self.projectId,
            notificationChannelId: self.notificationChannelId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update(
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

    public func delete(force: Bool? = nil) async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.projects.notificationChannels.delete(
            projectId: self.projectId,
            notificationChannelId: self.notificationChannelId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.DeleteQuery(force: force)
        )
    }

    public func getVerificationCode(
        fields: String? = nil,
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.GetNotificationChannelVerificationCodeResponse {
        try await self.contract.projects.notificationChannels.getVerificationCode(
            projectId: self.projectId,
            notificationChannelId: self.notificationChannelId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetVerificationCodeQuery(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetVerificationCode(expireTime: expireTime)
        )
    }

    public func sendVerificationCode(_ request: JSON) async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.projects.notificationChannels.sendVerificationCode(projectId: self.projectId, notificationChannelId: self.notificationChannelId, request)
    }

    public func verify(code: String, fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannel {
        try await self.contract.projects.notificationChannels.verify(
            projectId: self.projectId,
            notificationChannelId: self.notificationChannelId,
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.VerifyQuery(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Verify(code: code)
        )
    }
}
