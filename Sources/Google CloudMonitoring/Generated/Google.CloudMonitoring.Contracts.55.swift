public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Parent.Service {
    public struct ServiceLevelObjective: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let parentType: String
        package let parentId: String
        package let serviceId: String
        package let serviceLevelObjectiveId: String
    }
}

extension Google.CloudMonitoring.Path.Parent.Service {
    public func serviceLevelObjective(_ serviceLevelObjectiveId: String) -> Google.CloudMonitoring.Path.Parent.Service.ServiceLevelObjective {
        .init(contract: contract, parentType: parentType, parentId: parentId, serviceId: serviceId, serviceLevelObjectiveId: serviceLevelObjectiveId)
    }
}

extension Google.CloudMonitoring.Path.Parent.Service.ServiceLevelObjective {
    public func get(
        view: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery.View? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ServiceLevelObjective {
        try await self.contract.services.serviceLevelObjectives.get(
            parentType: self.parentType,
            parentId: self.parentId,
            serviceId: self.serviceId,
            serviceLevelObjectiveId: self.serviceLevelObjectiveId,
            GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery(view: view)
        )
    }

    public func update(
        _ query: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.UpdateQuery,
        _ request: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ServiceLevelObjective {
        try await self.contract.services.serviceLevelObjectives.update(
            parentType: self.parentType,
            parentId: self.parentId,
            serviceId: self.serviceId,
            serviceLevelObjectiveId: self.serviceLevelObjectiveId,
            query,
            request
        )
    }

    public func delete() async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.services.serviceLevelObjectives.delete(
            parentType: self.parentType,
            parentId: self.parentId,
            serviceId: self.serviceId,
            serviceLevelObjectiveId: self.serviceLevelObjectiveId
        )
    }
}
