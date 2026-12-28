import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonPathMatcher: Hashable, Sendable, JSON.Coded {
        @Named("jsonMatcher")
        public var jsonMatcher: Google.CloudMonitoring.JsonPathMatcher.JsonMatcher?
        @Named("jsonPath")
        public var jsonPath: String?

        public init(jsonMatcher: Google.CloudMonitoring.JsonPathMatcher.JsonMatcher? = nil, jsonPath: String? = nil) {
            self.jsonMatcher = jsonMatcher
            self.jsonPath = jsonPath
        }
    }
}

extension Google.CloudMonitoring.JsonPathMatcher.JsonMatcher {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JSON_PATH_MATCHER_OPTION_UNSPECIFIED": .jsonPathMatcherOptionUnspecified
            case "EXACT_MATCH": .exactMatch
            case "REGEX_MATCH": .regexMatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jsonPathMatcherOptionUnspecified: "JSON_PATH_MATCHER_OPTION_UNSPECIFIED"
        case .exactMatch: "EXACT_MATCH"
        case .regexMatch: "REGEX_MATCH"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.JsonPathMatcher {
    public enum JsonMatcher: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jsonPathMatcherOptionUnspecified
        case exactMatch
        case regexMatch
        case other(String)
    }
}
