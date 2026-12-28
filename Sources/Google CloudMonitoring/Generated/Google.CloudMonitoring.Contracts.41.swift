public import Google_CloudMonitoring_Types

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
    public func get() async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.AlertPolicy {
        try await self.contract.projects.alertPolicies.get(projectId: self.projectId, alertPolicyId: self.alertPolicyId)
    }

    public func update(
        _ query: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.UpdateQuery,
        _ request: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.AlertPolicy {
        try await self.contract.projects.alertPolicies.update(projectId: self.projectId, alertPolicyId: self.alertPolicyId, query, request)
    }

    public func delete() async throws(Google.CloudMonitoring.Failure) { try await self.contract.projects.alertPolicies.delete(projectId: self.projectId, alertPolicyId: self.alertPolicyId) }
}
