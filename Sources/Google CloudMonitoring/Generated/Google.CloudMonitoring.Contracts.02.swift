public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudMonitoringContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            var timeSeries: GoogleCloudMonitoringContracts.API.Folders.TimeSeries { get }
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Folders: HTTP.Interface {}
