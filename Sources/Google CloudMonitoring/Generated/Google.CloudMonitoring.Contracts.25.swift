public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path {
    public struct UptimeCheckIps: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
    }
}

extension Google.CloudMonitoring.Path {
    public var uptimeCheckIps: Google.CloudMonitoring.Path.UptimeCheckIps { .init(contract: contract) }
}

extension Google.CloudMonitoring.Path.UptimeCheckIps {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListUptimeCheckIpsResponse {
        try await self.contract.uptimeCheckIps.list(GoogleCloudMonitoringContracts.API.UptimeCheckIps.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields))
    }
}
