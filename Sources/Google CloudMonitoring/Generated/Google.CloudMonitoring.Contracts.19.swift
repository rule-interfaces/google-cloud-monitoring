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

extension GoogleCloudMonitoringContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UptimeCheckIps: UptimeCheckIps.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleCloudMonitoringContracts.API.UptimeCheckIps.Request.ListQuery) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListUptimeCheckIpsResponse
        }
    }
}

extension GoogleCloudMonitoringContracts.API.UptimeCheckIps: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.UptimeCheckIps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/uptimeCheckIps"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.UptimeCheckIps.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.UptimeCheckIps {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.UptimeCheckIps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
