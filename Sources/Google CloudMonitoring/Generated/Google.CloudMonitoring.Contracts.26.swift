public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path {
    public struct Folder: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let folderId: String
    }
}

extension Google.CloudMonitoring.Path {
    public func folder(_ folderId: String) -> Google.CloudMonitoring.Path.Folder { .init(contract: contract, folderId: folderId) }
}
