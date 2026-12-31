public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCloudMonitoringContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snoozes: Snoozes.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListSnoozesResponse
            func create(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.CreateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Create
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Snooze
            func get(
                projectId: String,
                snoozeId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Snooze
            func update(
                projectId: String,
                snoozeId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.UpdateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Update
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Snooze
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "snoozes"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "snoozes"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "snoozes"
        \.snoozeId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/projects"
        \.projectId
        "snoozes"
        \.snoozeId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request.Update.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var criteria: Google.CloudMonitoring.Criteria?
        @Named("displayName")
        public var displayName: String?
        public var interval: Google.CloudMonitoring.TimeInterval?
        public var name: String?

        public init(criteria: Google.CloudMonitoring.Criteria? = nil, displayName: String? = nil, interval: Google.CloudMonitoring.TimeInterval? = nil, name: String? = nil) {
            self.criteria = criteria
            self.displayName = displayName
            self.interval = interval
            self.name = name
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Snoozes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var criteria: Google.CloudMonitoring.Criteria?
        @Named("displayName")
        public var displayName: String?
        public var interval: Google.CloudMonitoring.TimeInterval?
        public var name: String?

        public init(criteria: Google.CloudMonitoring.Criteria? = nil, displayName: String? = nil, interval: Google.CloudMonitoring.TimeInterval? = nil, name: String? = nil) {
            self.criteria = criteria
            self.displayName = displayName
            self.interval = interval
            self.name = name
        }
    }
}
