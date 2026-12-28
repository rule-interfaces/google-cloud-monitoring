public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path.Parent {
    public struct Services: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudMonitoring.Path.Parent {
    public var services: Google.CloudMonitoring.Path.Parent.Services { .init(contract: contract, parentType: parentType, parentId: parentId) }
}

extension Google.CloudMonitoring.Path.Parent.Services {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListServicesResponse {
        try await self.contract.services.list(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudMonitoringContracts.API.Services.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudMonitoringContracts.API.Services.Request.CreateQuery,
        _ request: GoogleCloudMonitoringContracts.API.Services.Request.Create
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Service {
        try await self.contract.services.create(parentType: self.parentType, parentId: self.parentId, query, request)
    }
}
