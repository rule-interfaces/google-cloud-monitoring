public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers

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
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Snooze {
        try await self.contract.projects.snoozes.get(projectId: self.projectId, snoozeId: self.snoozeId, GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.GetQuery(fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        criteria: Google.CloudMonitoring.Criteria? = nil,
        displayName: String? = nil,
        interval: Google.CloudMonitoring.TimeInterval? = nil,
        name: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Snooze {
        try await self.contract.projects.snoozes.update(
            projectId: self.projectId,
            snoozeId: self.snoozeId,
            GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Update(criteria: criteria, displayName: displayName, interval: interval, name: name)
        )
    }
}
