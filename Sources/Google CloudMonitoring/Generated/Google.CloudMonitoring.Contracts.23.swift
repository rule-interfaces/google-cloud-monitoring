public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path {
    public struct Organizations: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
    }
}

extension Google.CloudMonitoring.Path {
    public var organizations: Google.CloudMonitoring.Path.Organizations { .init(contract: contract) }
}
