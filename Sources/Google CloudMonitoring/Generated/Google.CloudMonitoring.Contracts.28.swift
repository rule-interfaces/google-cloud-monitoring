public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path {
    public struct Organization: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let organizationId: String
    }
}

extension Google.CloudMonitoring.Path {
    public func organization(_ organizationId: String) -> Google.CloudMonitoring.Path.Organization { .init(contract: contract, organizationId: organizationId) }
}
