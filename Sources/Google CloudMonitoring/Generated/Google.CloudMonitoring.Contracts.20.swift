public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudMonitoringContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var folders: GoogleCloudMonitoringContracts.API.Folders { get }
            var organizations: GoogleCloudMonitoringContracts.API.Organizations { get }
            var projects: GoogleCloudMonitoringContracts.API.Projects { get }
            var services: GoogleCloudMonitoringContracts.API.Services { get }
            var uptimeCheckIps: GoogleCloudMonitoringContracts.API.UptimeCheckIps { get }
        }
    }
}

extension GoogleCloudMonitoringContracts.API: HTTP.Interface {}
