public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path {
    public struct Folders: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
    }
}

extension Google.CloudMonitoring.Path {
    public var folders: Google.CloudMonitoring.Path.Folders { .init(contract: contract) }
}
