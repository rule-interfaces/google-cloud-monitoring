public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct Alerts: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var alerts: Google.CloudMonitoring.Path.Project.Alerts { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.Alerts {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListAlertsResponse {
        try await self.contract.projects.alerts.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.Alerts.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
