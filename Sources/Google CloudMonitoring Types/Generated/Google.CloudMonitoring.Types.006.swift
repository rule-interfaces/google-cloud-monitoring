import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Documentation: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var links: [Google.CloudMonitoring.Link]?
        @Named("mimeType")
        public var mimeType: String?
        public var subject: String?

        public init(content: String? = nil, links: [Google.CloudMonitoring.Link]? = nil, mimeType: String? = nil, subject: String? = nil) {
            self.content = content
            self.links = links
            self.mimeType = mimeType
            self.subject = subject
        }
    }
}
