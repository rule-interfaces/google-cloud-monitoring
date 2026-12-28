public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudMonitoringContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var timeSeries: GoogleCloudMonitoringContracts.API.Organizations.TimeSeries { get }
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Organizations: HTTP.Interface {}
