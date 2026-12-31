public import Google_CloudMonitoring_Types
public import JSON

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
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListServicesResponse {
        try await self.contract.services.list(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudMonitoringContracts.API.Services.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        serviceId: String? = nil,
        fields: String? = nil,
        appEngine: Google.CloudMonitoring.AppEngine? = nil,
        basicService: Google.CloudMonitoring.BasicService? = nil,
        cloudEndpoints: Google.CloudMonitoring.CloudEndpoints? = nil,
        cloudRun: Google.CloudMonitoring.CloudRun? = nil,
        clusterIstio: Google.CloudMonitoring.ClusterIstio? = nil,
        custom: JSON? = nil,
        displayName: String? = nil,
        gkeNamespace: Google.CloudMonitoring.GkeNamespace? = nil,
        gkeService: Google.CloudMonitoring.GkeService? = nil,
        gkeWorkload: Google.CloudMonitoring.GkeWorkload? = nil,
        istioCanonicalService: Google.CloudMonitoring.IstioCanonicalService? = nil,
        meshIstio: Google.CloudMonitoring.MeshIstio? = nil,
        name: String? = nil,
        telemetry: Google.CloudMonitoring.Telemetry? = nil,
        userLabels: [String: String]? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Service {
        try await self.contract.services.create(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudMonitoringContracts.API.Services.Request.CreateQuery(serviceId: serviceId, fields: fields),
            GoogleCloudMonitoringContracts.API.Services.Request.Create(
                appEngine: appEngine,
                basicService: basicService,
                cloudEndpoints: cloudEndpoints,
                cloudRun: cloudRun,
                clusterIstio: clusterIstio,
                custom: custom,
                displayName: displayName,
                gkeNamespace: gkeNamespace,
                gkeService: gkeService,
                gkeWorkload: gkeWorkload,
                istioCanonicalService: istioCanonicalService,
                meshIstio: meshIstio,
                name: name,
                telemetry: telemetry,
                userLabels: userLabels
            )
        )
    }
}
