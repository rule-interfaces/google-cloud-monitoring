public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct Alert: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let alertId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func alert(_ alertId: String) -> Google.CloudMonitoring.Path.Project.Alert { .init(contract: contract, projectId: projectId, alertId: alertId) }
}

extension Google.CloudMonitoring.Path.Project.Alert {
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Alert {
        try await self.contract.projects.alerts.get(projectId: self.projectId, alertId: self.alertId, GoogleCloudMonitoringContracts.API.Projects.Alerts.Request.GetQuery(fields: fields))
    }
}
