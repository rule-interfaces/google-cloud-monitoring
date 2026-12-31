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
import JSON

extension GoogleCloudMonitoringContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                alertId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Alerts.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Alert
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Alerts.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListAlertsResponse
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Alerts: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "alerts"
        \.alertId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Alerts.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "alerts"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Alerts.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Alerts {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Alerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
