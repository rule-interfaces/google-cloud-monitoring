public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers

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
        view: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ServiceLevelObjective {
        try await self.contract.services.serviceLevelObjectives.get(
            parentType: self.parentType,
            parentId: self.parentId,
            serviceId: self.serviceId,
            serviceLevelObjectiveId: self.serviceLevelObjectiveId,
            GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery(view: view, fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        calendarPeriod: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update.CalendarPeriod? = nil,
        displayName: String? = nil,
        goal: Double? = nil,
        name: String? = nil,
        rollingPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        serviceLevelIndicator: Google.CloudMonitoring.ServiceLevelIndicator? = nil,
        userLabels: [String: String]? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ServiceLevelObjective {
        try await self.contract.services.serviceLevelObjectives.update(
            parentType: self.parentType,
            parentId: self.parentId,
            serviceId: self.serviceId,
            serviceLevelObjectiveId: self.serviceLevelObjectiveId,
            GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update(
                calendarPeriod: calendarPeriod,
                displayName: displayName,
                goal: goal,
                name: name,
                rollingPeriod: rollingPeriod,
                serviceLevelIndicator: serviceLevelIndicator,
                userLabels: userLabels
            )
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
