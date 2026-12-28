public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectdPayload: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: [String: Google.CloudMonitoring.TypedValue]?
        public var plugin: String?
        @Named("pluginInstance")
        public var pluginInstance: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?
        @Named("typeInstance")
        public var typeInstance: String?
        public var values: [Google.CloudMonitoring.CollectdValue]?

        public init(
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: [String: Google.CloudMonitoring.TypedValue]? = nil,
            plugin: String? = nil,
            pluginInstance: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: String? = nil,
            typeInstance: String? = nil,
            values: [Google.CloudMonitoring.CollectdValue]? = nil
        ) {
            self.endTime = endTime
            self.metadata = metadata
            self.plugin = plugin
            self.pluginInstance = pluginInstance
            self.startTime = startTime
            self.type = type
            self.typeInstance = typeInstance
            self.values = values
        }
    }
}
