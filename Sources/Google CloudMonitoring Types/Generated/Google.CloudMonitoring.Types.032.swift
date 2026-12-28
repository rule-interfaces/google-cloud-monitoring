import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentMatcher: Hashable, Sendable, JSON.Coded {
        public var content: String?
        @Named("jsonPathMatcher")
        public var jsonPathMatcher: Google.CloudMonitoring.JsonPathMatcher?
        public var matcher: Google.CloudMonitoring.ContentMatcher.Matcher?

        public init(content: String? = nil, jsonPathMatcher: Google.CloudMonitoring.JsonPathMatcher? = nil, matcher: Google.CloudMonitoring.ContentMatcher.Matcher? = nil) {
            self.content = content
            self.jsonPathMatcher = jsonPathMatcher
            self.matcher = matcher
        }
    }
}

extension Google.CloudMonitoring.ContentMatcher.Matcher {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTENT_MATCHER_OPTION_UNSPECIFIED": .contentMatcherOptionUnspecified
            case "CONTAINS_STRING": .containsString
            case "NOT_CONTAINS_STRING": .notContainsString
            case "MATCHES_REGEX": .matchesRegex
            case "NOT_MATCHES_REGEX": .notMatchesRegex
            case "MATCHES_JSON_PATH": .matchesJsonPath
            case "NOT_MATCHES_JSON_PATH": .notMatchesJsonPath
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentMatcherOptionUnspecified: "CONTENT_MATCHER_OPTION_UNSPECIFIED"
        case .containsString: "CONTAINS_STRING"
        case .notContainsString: "NOT_CONTAINS_STRING"
        case .matchesRegex: "MATCHES_REGEX"
        case .notMatchesRegex: "NOT_MATCHES_REGEX"
        case .matchesJsonPath: "MATCHES_JSON_PATH"
        case .notMatchesJsonPath: "NOT_MATCHES_JSON_PATH"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.ContentMatcher {
    public enum Matcher: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentMatcherOptionUnspecified
        case containsString
        case notContainsString
        case matchesRegex
        case notMatchesRegex
        case matchesJsonPath
        case notMatchesJsonPath
        case other(String)
    }
}
