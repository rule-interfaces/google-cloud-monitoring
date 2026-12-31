public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers

extension Google.CloudMonitoring.Path.Project {
    public struct UptimeCheckConfig: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
        package let uptimeCheckConfigId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public func uptimeCheckConfig(_ uptimeCheckConfigId: String) -> Google.CloudMonitoring.Path.Project.UptimeCheckConfig {
        .init(contract: contract, projectId: projectId, uptimeCheckConfigId: uptimeCheckConfigId)
    }
}

extension Google.CloudMonitoring.Path.Project.UptimeCheckConfig {
    public func get(fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.UptimeCheckConfig {
        try await self.contract.projects.uptimeCheckConfigs.get(
            projectId: self.projectId,
            uptimeCheckConfigId: self.uptimeCheckConfigId,
            GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        checkerType: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.CheckerType? = nil,
        contentMatchers: [Google.CloudMonitoring.ContentMatcher]? = nil,
        disabled: Bool? = nil,
        displayName: String? = nil,
        httpCheck: Google.CloudMonitoring.HttpCheck? = nil,
        internalCheckers: [Google.CloudMonitoring.InternalChecker]? = nil,
        isInternal: Bool? = nil,
        logCheckFailures: Bool? = nil,
        monitoredResource: Google.CloudMonitoring.MonitoredResource? = nil,
        name: String? = nil,
        period: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        resourceGroup: Google.CloudMonitoring.ResourceGroup? = nil,
        selectedRegions: [GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.SelectedRegions]? = nil,
        syntheticMonitor: Google.CloudMonitoring.SyntheticMonitorTarget? = nil,
        tcpCheck: Google.CloudMonitoring.TcpCheck? = nil,
        timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        userLabels: [String: String]? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.UptimeCheckConfig {
        try await self.contract.projects.uptimeCheckConfigs.update(
            projectId: self.projectId,
            uptimeCheckConfigId: self.uptimeCheckConfigId,
            GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update(
                checkerType: checkerType,
                contentMatchers: contentMatchers,
                disabled: disabled,
                displayName: displayName,
                httpCheck: httpCheck,
                internalCheckers: internalCheckers,
                isInternal: isInternal,
                logCheckFailures: logCheckFailures,
                monitoredResource: monitoredResource,
                name: name,
                period: period,
                resourceGroup: resourceGroup,
                selectedRegions: selectedRegions,
                syntheticMonitor: syntheticMonitor,
                tcpCheck: tcpCheck,
                timeout: timeout,
                userLabels: userLabels
            )
        )
    }

    public func delete() async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.projects.uptimeCheckConfigs.delete(projectId: self.projectId, uptimeCheckConfigId: self.uptimeCheckConfigId)
    }
}
