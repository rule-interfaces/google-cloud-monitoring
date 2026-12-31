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
    public struct NotificationChannelDescriptors: NotificationChannelDescriptors.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                notificationChannelDescriptorId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannelDescriptor
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListNotificationChannelDescriptorsResponse
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "notificationChannelDescriptors"
        \.notificationChannelDescriptorId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "notificationChannelDescriptors"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannelDescriptors.Request {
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
