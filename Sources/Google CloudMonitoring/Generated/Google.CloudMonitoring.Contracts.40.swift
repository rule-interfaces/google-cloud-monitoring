public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers

extension Google.CloudMonitoring.Path.Project {
    public struct UptimeCheckConfigs: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var uptimeCheckConfigs: Google.CloudMonitoring.Path.Project.UptimeCheckConfigs { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.UptimeCheckConfigs {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListUptimeCheckConfigsResponse {
        try await self.contract.projects.uptimeCheckConfigs.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        checkerType: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.CheckerType? = nil,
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
        selectedRegions: [GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.SelectedRegions]? = nil,
        syntheticMonitor: Google.CloudMonitoring.SyntheticMonitorTarget? = nil,
        tcpCheck: Google.CloudMonitoring.TcpCheck? = nil,
        timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        userLabels: [String: String]? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.UptimeCheckConfig {
        try await self.contract.projects.uptimeCheckConfigs.create(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.CreateQuery(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create(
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
}
