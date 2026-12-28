public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Parent.Service {
    public struct ServiceLevelObjectives: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let parentType: String
        package let parentId: String
        package let serviceId: String
    }
}

extension Google.CloudMonitoring.Path.Parent.Service {
    public var serviceLevelObjectives: Google.CloudMonitoring.Path.Parent.Service.ServiceLevelObjectives {
        .init(contract: contract, parentType: parentType, parentId: parentId, serviceId: serviceId)
    }
}

extension Google.CloudMonitoring.Path.Parent.Service.ServiceLevelObjectives {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        view: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery.View? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListServiceLevelObjectivesResponse {
        try await self.contract.services.serviceLevelObjectives.list(
            parentType: self.parentType,
            parentId: self.parentId,
            serviceId: self.serviceId,
            GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, view: view)
        )
    }

    public func create(
        _ query: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.CreateQuery,
        _ request: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ServiceLevelObjective {
        try await self.contract.services.serviceLevelObjectives.create(parentType: self.parentType, parentId: self.parentId, serviceId: self.serviceId, query, request)
    }
}
