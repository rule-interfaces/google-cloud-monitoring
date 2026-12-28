import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppEngine: Hashable, Sendable, JSON.Coded {
        @Named("moduleId")
        public var moduleId: String?

        public init(moduleId: String? = nil) {
            self.moduleId = moduleId
        }
    }
}
