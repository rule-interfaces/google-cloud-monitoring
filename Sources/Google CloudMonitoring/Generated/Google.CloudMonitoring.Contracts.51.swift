public import Google_CloudMonitoring_Types

extension Google.CloudMonitoring.Path {
    public struct Parent: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudMonitoring.Path {
    public func parent(_ parentType: String, _ parentId: String) -> Google.CloudMonitoring.Path.Parent { .init(contract: contract, parentType: parentType, parentId: parentId) }
}
