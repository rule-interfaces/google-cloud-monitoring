import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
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
