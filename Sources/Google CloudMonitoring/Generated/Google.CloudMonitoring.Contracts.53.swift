public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers
public import JSON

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
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Service {
        try await self.contract.services.get(
            parentType: self.parentType,
            parentId: self.parentId,
            serviceId: self.serviceId,
            GoogleCloudMonitoringContracts.API.Services.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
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
        try await self.contract.services.update(
            parentType: self.parentType,
            parentId: self.parentId,
            serviceId: self.serviceId,
            GoogleCloudMonitoringContracts.API.Services.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudMonitoringContracts.API.Services.Request.Update(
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

    public func delete() async throws(Google.CloudMonitoring.Failure) { try await self.contract.services.delete(parentType: self.parentType, parentId: self.parentId, serviceId: self.serviceId) }
}
