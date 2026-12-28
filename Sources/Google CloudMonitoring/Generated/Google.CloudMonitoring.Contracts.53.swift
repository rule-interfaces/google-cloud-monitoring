public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Parent {
    public struct Service: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let parentType: String
        package let parentId: String
        package let serviceId: String
    }
}

extension Google.CloudMonitoring.Path.Parent {
    public func service(_ serviceId: String) -> Google.CloudMonitoring.Path.Parent.Service { .init(contract: contract, parentType: parentType, parentId: parentId, serviceId: serviceId) }
}

extension Google.CloudMonitoring.Path.Parent.Service {
    public func get() async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Service {
        try await self.contract.services.get(parentType: self.parentType, parentId: self.parentId, serviceId: self.serviceId)
    }

    public func update(
        _ query: GoogleCloudMonitoringContracts.API.Services.Request.UpdateQuery,
        _ request: GoogleCloudMonitoringContracts.API.Services.Request.Update
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Service {
        try await self.contract.services.update(parentType: self.parentType, parentId: self.parentId, serviceId: self.serviceId, query, request)
    }

    public func delete() async throws(Google.CloudMonitoring.Failure) { try await self.contract.services.delete(parentType: self.parentType, parentId: self.parentId, serviceId: self.serviceId) }
}
