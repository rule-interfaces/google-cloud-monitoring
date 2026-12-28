public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exemplar: Hashable, Sendable, JSON.Coded {
        public var attachments: [[String: JSON]]?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Double?

        public init(attachments: [[String: JSON]]? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Double? = nil) {
            self.attachments = attachments
            self.timestamp = timestamp
            self.value = value
        }
    }
}
