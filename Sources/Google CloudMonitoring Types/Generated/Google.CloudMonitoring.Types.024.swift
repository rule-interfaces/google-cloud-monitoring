public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNotificationChannelVerificationCodeResponse: Hashable, Sendable, JSON.Coded {
        public var code: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(code: String? = nil, expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.code = code
            self.expireTime = expireTime
        }
    }
}
