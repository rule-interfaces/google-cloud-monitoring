import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IstioCanonicalService: Hashable, Sendable, JSON.Coded {
        @Named("canonicalService")
        public var canonicalService: String?
        @Named("canonicalServiceNamespace")
        public var canonicalServiceNamespace: String?
        @Named("meshUid")
        public var meshUid: String?

        public init(canonicalService: String? = nil, canonicalServiceNamespace: String? = nil, meshUid: String? = nil) {
            self.canonicalService = canonicalService
            self.canonicalServiceNamespace = canonicalServiceNamespace
            self.meshUid = meshUid
        }
    }
}
