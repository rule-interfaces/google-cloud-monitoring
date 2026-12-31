import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudMonitoring_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCloudMonitoringContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var alertPolicies: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies { get }
            var alerts: GoogleCloudMonitoringContracts.API.Projects.Alerts { get }
            var groups: GoogleCloudMonitoringContracts.API.Projects.Groups { get }
            var metricDescriptors: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors { get }
            var monitoredResourceDescriptors: GoogleCloudMonitoringContracts.API.Projects.MonitoredResourceDescriptors { get }
            var notificationChannelDescriptors: GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors { get }
            var notificationChannels: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels { get }
            var snoozes: GoogleCloudMonitoringContracts.API.Projects.Snoozes { get }
            var timeSeries: GoogleCloudMonitoringContracts.API.Projects.TimeSeries { get }
            var uptimeCheckConfigs: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs { get }
            func collectdTimeSeries(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Request.CollectdTimeSeriesQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.Request.CollectdTimeSeries
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.CreateCollectdTimeSeriesResponse
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.CollectdTimeSeries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "collectdTimeSeries"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Request.CollectdTimeSeriesQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.Request.CollectdTimeSeries.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CollectdTimeSeriesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectdTimeSeries: Hashable, Sendable, JSON.Coded {
        @Named("collectdPayloads")
        public var collectdPayloads: [Google.CloudMonitoring.CollectdPayload]?
        @Named("collectdVersion")
        public var collectdVersion: String?
        public var resource: Google.CloudMonitoring.MonitoredResource?

        public init(collectdPayloads: [Google.CloudMonitoring.CollectdPayload]? = nil, collectdVersion: String? = nil, resource: Google.CloudMonitoring.MonitoredResource? = nil) {
            self.collectdPayloads = collectdPayloads
            self.collectdVersion = collectdVersion
            self.resource = resource
        }
    }
}
