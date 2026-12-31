public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers

extension Google.CloudMonitoring.Path.Project {
    public struct AlertPolicy: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let alertPolicyId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func alertPolicy(_ alertPolicyId: String) -> Google.CloudMonitoring.Path.Project.AlertPolicy { .init(contract: contract, projectId: projectId, alertPolicyId: alertPolicyId) }
}

extension Google.CloudMonitoring.Path.Project.AlertPolicy {
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.AlertPolicy {
        try await self.contract.projects.alertPolicies.get(
            projectId: self.projectId,
            alertPolicyId: self.alertPolicyId,
            GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        alertStrategy: Google.CloudMonitoring.AlertStrategy? = nil,
        combiner: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Combiner? = nil,
        conditions: [Google.CloudMonitoring.Condition]? = nil,
        creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
        displayName: String? = nil,
        documentation: Google.CloudMonitoring.Documentation? = nil,
        enabled: Bool? = nil,
        mutationRecord: Google.CloudMonitoring.MutationRecord? = nil,
        name: String? = nil,
        notificationChannels: [String]? = nil,
        severity: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Severity? = nil,
        userLabels: [String: String]? = nil,
        validity: Google.CloudMonitoring.Status? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.AlertPolicy {
        try await self.contract.projects.alertPolicies.update(
            projectId: self.projectId,
            alertPolicyId: self.alertPolicyId,
            GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update(
                alertStrategy: alertStrategy,
                combiner: combiner,
                conditions: conditions,
                creationRecord: creationRecord,
                displayName: displayName,
                documentation: documentation,
                enabled: enabled,
                mutationRecord: mutationRecord,
                name: name,
                notificationChannels: notificationChannels,
                severity: severity,
                userLabels: userLabels,
                validity: validity
            )
        )
    }

    public func delete() async throws(Google.CloudMonitoring.Failure) { try await self.contract.projects.alertPolicies.delete(projectId: self.projectId, alertPolicyId: self.alertPolicyId) }
}
