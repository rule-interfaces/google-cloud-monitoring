public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path {
    public struct Projects: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
    }
}

extension Google.CloudMonitoring.Path {
    public var projects: Google.CloudMonitoring.Path.Projects { .init(contract: contract) }
}
