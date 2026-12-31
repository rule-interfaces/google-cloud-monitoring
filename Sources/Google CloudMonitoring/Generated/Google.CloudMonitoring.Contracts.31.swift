public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Project {
    public struct AlertPolicies: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var alertPolicies: Google.CloudMonitoring.Path.Project.AlertPolicies { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.AlertPolicies {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListAlertPoliciesResponse {
        try await self.contract.projects.alertPolicies.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        alertStrategy: Google.CloudMonitoring.AlertStrategy? = nil,
        combiner: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Combiner? = nil,
        conditions: [Google.CloudMonitoring.Condition]? = nil,
        creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
        displayName: String? = nil,
        documentation: Google.CloudMonitoring.Documentation? = nil,
        enabled: Bool? = nil,
        mutationRecord: Google.CloudMonitoring.MutationRecord? = nil,
        name: String? = nil,
        notificationChannels: [String]? = nil,
        severity: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Severity? = nil,
        userLabels: [String: String]? = nil,
        validity: Google.CloudMonitoring.Status? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.AlertPolicy {
        try await self.contract.projects.alertPolicies.create(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.CreateQuery(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create(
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
}
