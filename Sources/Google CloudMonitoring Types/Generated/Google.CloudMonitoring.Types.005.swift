public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MutationRecord: Hashable, Sendable, JSON.Coded {
        @Named("mutateTime")
        public var mutateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("mutatedBy")
        public var mutatedBy: String?

        public init(mutateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, mutatedBy: String? = nil) {
            self.mutateTime = mutateTime
            self.mutatedBy = mutatedBy
        }
    }
}
