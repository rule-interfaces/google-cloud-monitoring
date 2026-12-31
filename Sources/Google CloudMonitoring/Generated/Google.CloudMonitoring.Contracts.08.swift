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

extension GoogleCloudMonitoringContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var members: GoogleCloudMonitoringContracts.API.Projects.Groups.Members { get }
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListGroupsResponse
            func create(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.CreateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Create
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group
            func get(
                projectId: String,
                groupId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group
            func replace(
                projectId: String,
                groupId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ReplaceQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Replace
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Group
            func delete(projectId: String, groupId: String, _ query: GoogleCloudMonitoringContracts.API.Projects.Groups.Request.DeleteQuery) async throws(Google.CloudMonitoring.Failure)
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "groups"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "groups"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Groups.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "groups"
        \.groupId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Groups.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/projects"
        \.projectId
        "groups"
        \.groupId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Groups.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.Groups.Request.Replace.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/projects"
        \.projectId
        "groups"
        \.groupId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Groups.Request.DeleteQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ancestorsOfGroup")
        public var ancestorsOfGroup: String?
        @Named("childrenOfGroup")
        public var childrenOfGroup: String?
        @Named("descendantsOfGroup")
        public var descendantsOfGroup: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(ancestorsOfGroup: String? = nil, childrenOfGroup: String? = nil, descendantsOfGroup: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.ancestorsOfGroup = ancestorsOfGroup
            self.childrenOfGroup = childrenOfGroup
            self.descendantsOfGroup = descendantsOfGroup
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("validateOnly")
        public var validateOnly: Bool?
        public var fields: String?

        public init(validateOnly: Bool? = nil, fields: String? = nil) {
            self.validateOnly = validateOnly
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var filter: String?
        @Named("isCluster")
        public var isCluster: Bool?
        public var name: String?
        @Named("parentName")
        public var parentName: String?

        public init(displayName: String? = nil, filter: String? = nil, isCluster: Bool? = nil, name: String? = nil, parentName: String? = nil) {
            self.displayName = displayName
            self.filter = filter
            self.isCluster = isCluster
            self.name = name
            self.parentName = parentName
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("validateOnly")
        public var validateOnly: Bool?
        public var fields: String?

        public init(validateOnly: Bool? = nil, fields: String? = nil) {
            self.validateOnly = validateOnly
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var filter: String?
        @Named("isCluster")
        public var isCluster: Bool?
        public var name: String?
        @Named("parentName")
        public var parentName: String?

        public init(displayName: String? = nil, filter: String? = nil, isCluster: Bool? = nil, name: String? = nil, parentName: String? = nil) {
            self.displayName = displayName
            self.filter = filter
            self.isCluster = isCluster
            self.name = name
            self.parentName = parentName
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var recursive: Bool?

        public init(recursive: Bool? = nil) {
            self.recursive = recursive
        }
    }
}
