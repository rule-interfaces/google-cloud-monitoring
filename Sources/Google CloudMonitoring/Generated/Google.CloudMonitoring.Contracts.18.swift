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

extension GoogleCloudMonitoringContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var serviceLevelObjectives: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives { get }
            func list(
                parentType: String,
                parentId: String,
                _ query: GoogleCloudMonitoringContracts.API.Services.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListServicesResponse
            func create(
                parentType: String,
                parentId: String,
                _ query: GoogleCloudMonitoringContracts.API.Services.Request.CreateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Services.Request.Create
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Service
            func get(
                parentType: String,
                parentId: String,
                serviceId: String,
                _ query: GoogleCloudMonitoringContracts.API.Services.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Service
            func update(
                parentType: String,
                parentId: String,
                serviceId: String,
                _ query: GoogleCloudMonitoringContracts.API.Services.Request.UpdateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Services.Request.Update
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.Service
            func delete(parentType: String, parentId: String, serviceId: String) async throws(Google.CloudMonitoring.Failure)
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.parentType
        \.parentId
        "services"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Services.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.parentType
        \.parentId
        "services"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Services.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Services.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.parentType
        \.parentId
        "services"
        \.serviceId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Services.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3"
        \.parentType
        \.parentId
        "services"
        \.serviceId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Services.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Services.Request.Update.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.parentType
        \.parentId
        "services"
        \.serviceId
    }
}

extension GoogleCloudMonitoringContracts.API.Services {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Services.Request {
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

extension GoogleCloudMonitoringContracts.API.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("serviceId")
        public var serviceId: String?
        public var fields: String?

        public init(serviceId: String? = nil, fields: String? = nil) {
            self.serviceId = serviceId
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("appEngine")
        public var appEngine: Google.CloudMonitoring.AppEngine?
        @Named("basicService")
        public var basicService: Google.CloudMonitoring.BasicService?
        @Named("cloudEndpoints")
        public var cloudEndpoints: Google.CloudMonitoring.CloudEndpoints?
        @Named("cloudRun")
        public var cloudRun: Google.CloudMonitoring.CloudRun?
        @Named("clusterIstio")
        public var clusterIstio: Google.CloudMonitoring.ClusterIstio?
        public var custom: JSON?
        @Named("displayName")
        public var displayName: String?
        @Named("gkeNamespace")
        public var gkeNamespace: Google.CloudMonitoring.GkeNamespace?
        @Named("gkeService")
        public var gkeService: Google.CloudMonitoring.GkeService?
        @Named("gkeWorkload")
        public var gkeWorkload: Google.CloudMonitoring.GkeWorkload?
        @Named("istioCanonicalService")
        public var istioCanonicalService: Google.CloudMonitoring.IstioCanonicalService?
        @Named("meshIstio")
        public var meshIstio: Google.CloudMonitoring.MeshIstio?
        public var name: String?
        public var telemetry: Google.CloudMonitoring.Telemetry?
        @Named("userLabels")
        public var userLabels: [String: String]?

        @inline(never)
        public init(
            appEngine: Google.CloudMonitoring.AppEngine? = nil,
            basicService: Google.CloudMonitoring.BasicService? = nil,
            cloudEndpoints: Google.CloudMonitoring.CloudEndpoints? = nil,
            cloudRun: Google.CloudMonitoring.CloudRun? = nil,
            clusterIstio: Google.CloudMonitoring.ClusterIstio? = nil,
            custom: JSON? = nil,
            displayName: String? = nil,
            gkeNamespace: Google.CloudMonitoring.GkeNamespace? = nil,
            gkeService: Google.CloudMonitoring.GkeService? = nil,
            gkeWorkload: Google.CloudMonitoring.GkeWorkload? = nil,
            istioCanonicalService: Google.CloudMonitoring.IstioCanonicalService? = nil,
            meshIstio: Google.CloudMonitoring.MeshIstio? = nil,
            name: String? = nil,
            telemetry: Google.CloudMonitoring.Telemetry? = nil,
            userLabels: [String: String]? = nil
        ) {
            self.appEngine = appEngine
            self.basicService = basicService
            self.cloudEndpoints = cloudEndpoints
            self.cloudRun = cloudRun
            self.clusterIstio = clusterIstio
            self.custom = custom
            self.displayName = displayName
            self.gkeNamespace = gkeNamespace
            self.gkeService = gkeService
            self.gkeWorkload = gkeWorkload
            self.istioCanonicalService = istioCanonicalService
            self.meshIstio = meshIstio
            self.name = name
            self.telemetry = telemetry
            self.userLabels = userLabels
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.Request {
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

extension GoogleCloudMonitoringContracts.API.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("appEngine")
        public var appEngine: Google.CloudMonitoring.AppEngine?
        @Named("basicService")
        public var basicService: Google.CloudMonitoring.BasicService?
        @Named("cloudEndpoints")
        public var cloudEndpoints: Google.CloudMonitoring.CloudEndpoints?
        @Named("cloudRun")
        public var cloudRun: Google.CloudMonitoring.CloudRun?
        @Named("clusterIstio")
        public var clusterIstio: Google.CloudMonitoring.ClusterIstio?
        public var custom: JSON?
        @Named("displayName")
        public var displayName: String?
        @Named("gkeNamespace")
        public var gkeNamespace: Google.CloudMonitoring.GkeNamespace?
        @Named("gkeService")
        public var gkeService: Google.CloudMonitoring.GkeService?
        @Named("gkeWorkload")
        public var gkeWorkload: Google.CloudMonitoring.GkeWorkload?
        @Named("istioCanonicalService")
        public var istioCanonicalService: Google.CloudMonitoring.IstioCanonicalService?
        @Named("meshIstio")
        public var meshIstio: Google.CloudMonitoring.MeshIstio?
        public var name: String?
        public var telemetry: Google.CloudMonitoring.Telemetry?
        @Named("userLabels")
        public var userLabels: [String: String]?

        @inline(never)
        public init(
            appEngine: Google.CloudMonitoring.AppEngine? = nil,
            basicService: Google.CloudMonitoring.BasicService? = nil,
            cloudEndpoints: Google.CloudMonitoring.CloudEndpoints? = nil,
            cloudRun: Google.CloudMonitoring.CloudRun? = nil,
            clusterIstio: Google.CloudMonitoring.ClusterIstio? = nil,
            custom: JSON? = nil,
            displayName: String? = nil,
            gkeNamespace: Google.CloudMonitoring.GkeNamespace? = nil,
            gkeService: Google.CloudMonitoring.GkeService? = nil,
            gkeWorkload: Google.CloudMonitoring.GkeWorkload? = nil,
            istioCanonicalService: Google.CloudMonitoring.IstioCanonicalService? = nil,
            meshIstio: Google.CloudMonitoring.MeshIstio? = nil,
            name: String? = nil,
            telemetry: Google.CloudMonitoring.Telemetry? = nil,
            userLabels: [String: String]? = nil
        ) {
            self.appEngine = appEngine
            self.basicService = basicService
            self.cloudEndpoints = cloudEndpoints
            self.cloudRun = cloudRun
            self.clusterIstio = clusterIstio
            self.custom = custom
            self.displayName = displayName
            self.gkeNamespace = gkeNamespace
            self.gkeService = gkeService
            self.gkeWorkload = gkeWorkload
            self.istioCanonicalService = istioCanonicalService
            self.meshIstio = meshIstio
            self.name = name
            self.telemetry = telemetry
            self.userLabels = userLabels
        }
    }
}
