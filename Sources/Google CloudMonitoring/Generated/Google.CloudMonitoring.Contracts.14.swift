public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleCloudMonitoringContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeSeries: TimeSeries.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListTimeSeriesResponse
            func create(projectId: String, _ request: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Create) async throws(Google.CloudMonitoring.Failure)
            func createService(projectId: String, _ request: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.CreateService) async throws(Google.CloudMonitoring.Failure)
            func query(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Query2,
                _ request: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Query
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.QueryTimeSeriesResponse
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "timeSeries"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "timeSeries"
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.CreateService: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "timeSeries:createService"
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.CreateService.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "timeSeries:query"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Query2.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Query.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("aggregation.alignmentPeriod")
        public var aggregationAlignmentPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("aggregation.crossSeriesReducer")
        public var aggregationCrossSeriesReducer: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.AggregationCrossSeriesReducer?
        @Named("aggregation.groupByFields")
        public var aggregationGroupByFields: [String]?
        @Named("aggregation.perSeriesAligner")
        public var aggregationPerSeriesAligner: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.AggregationPerSeriesAligner?
        public var filter: String?
        @Named("interval.endTime")
        public var intervalEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("interval.startTime")
        public var intervalStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("secondaryAggregation.alignmentPeriod")
        public var secondaryAggregationAlignmentPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("secondaryAggregation.crossSeriesReducer")
        public var secondaryAggregationCrossSeriesReducer: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.SecondaryAggregationCrossSeriesReducer?
        @Named("secondaryAggregation.groupByFields")
        public var secondaryAggregationGroupByFields: [String]?
        @Named("secondaryAggregation.perSeriesAligner")
        public var secondaryAggregationPerSeriesAligner: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.SecondaryAggregationPerSeriesAligner?
        public var view: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.View?
        public var fields: String?

        public init(
            aggregationAlignmentPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            aggregationCrossSeriesReducer: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.AggregationCrossSeriesReducer? = nil,
            aggregationGroupByFields: [String]? = nil,
            aggregationPerSeriesAligner: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.AggregationPerSeriesAligner? = nil,
            filter: String? = nil,
            intervalEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            intervalStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            secondaryAggregationAlignmentPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            secondaryAggregationCrossSeriesReducer: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.SecondaryAggregationCrossSeriesReducer? = nil,
            secondaryAggregationGroupByFields: [String]? = nil,
            secondaryAggregationPerSeriesAligner: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.SecondaryAggregationPerSeriesAligner? = nil,
            view: GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.View? = nil,
            fields: String? = nil
        ) {
            self.aggregationAlignmentPeriod = aggregationAlignmentPeriod
            self.aggregationCrossSeriesReducer = aggregationCrossSeriesReducer
            self.aggregationGroupByFields = aggregationGroupByFields
            self.aggregationPerSeriesAligner = aggregationPerSeriesAligner
            self.filter = filter
            self.intervalEndTime = intervalEndTime
            self.intervalStartTime = intervalStartTime
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.secondaryAggregationAlignmentPeriod = secondaryAggregationAlignmentPeriod
            self.secondaryAggregationCrossSeriesReducer = secondaryAggregationCrossSeriesReducer
            self.secondaryAggregationGroupByFields = secondaryAggregationGroupByFields
            self.secondaryAggregationPerSeriesAligner = secondaryAggregationPerSeriesAligner
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("timeSeries")
        public var timeSeries: [Google.CloudMonitoring.TimeSeries]

        public init(timeSeries: [Google.CloudMonitoring.TimeSeries]) {
            self.timeSeries = timeSeries
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateService: Hashable, Sendable, JSON.Coded {
        @Named("timeSeries")
        public var timeSeries: [Google.CloudMonitoring.TimeSeries]

        public init(timeSeries: [Google.CloudMonitoring.TimeSeries]) {
            self.timeSeries = timeSeries
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var query: String
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?

        public init(query: String, pageSize: Int32? = nil, pageToken: String? = nil) {
            self.query = query
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.AggregationCrossSeriesReducer {
    public var description: String { rawValue }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.AggregationPerSeriesAligner {
    public var description: String { rawValue }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.SecondaryAggregationCrossSeriesReducer {
    public var description: String { rawValue }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.SecondaryAggregationPerSeriesAligner {
    public var description: String { rawValue }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery.View {
    public var description: String { rawValue }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery {
    public enum AggregationCrossSeriesReducer: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reduceNone = "REDUCE_NONE"
        case reduceMean = "REDUCE_MEAN"
        case reduceMin = "REDUCE_MIN"
        case reduceMax = "REDUCE_MAX"
        case reduceSum = "REDUCE_SUM"
        case reduceStddev = "REDUCE_STDDEV"
        case reduceCount = "REDUCE_COUNT"
        case reduceCountTrue = "REDUCE_COUNT_TRUE"
        case reduceCountFalse = "REDUCE_COUNT_FALSE"
        case reduceFractionTrue = "REDUCE_FRACTION_TRUE"
        case reducePercentile99 = "REDUCE_PERCENTILE_99"
        case reducePercentile95 = "REDUCE_PERCENTILE_95"
        case reducePercentile50 = "REDUCE_PERCENTILE_50"
        case reducePercentile05 = "REDUCE_PERCENTILE_05"
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery {
    public enum AggregationPerSeriesAligner: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alignNone = "ALIGN_NONE"
        case alignDelta = "ALIGN_DELTA"
        case alignRate = "ALIGN_RATE"
        case alignInterpolate = "ALIGN_INTERPOLATE"
        case alignNextOlder = "ALIGN_NEXT_OLDER"
        case alignMin = "ALIGN_MIN"
        case alignMax = "ALIGN_MAX"
        case alignMean = "ALIGN_MEAN"
        case alignCount = "ALIGN_COUNT"
        case alignSum = "ALIGN_SUM"
        case alignStddev = "ALIGN_STDDEV"
        case alignCountTrue = "ALIGN_COUNT_TRUE"
        case alignCountFalse = "ALIGN_COUNT_FALSE"
        case alignFractionTrue = "ALIGN_FRACTION_TRUE"
        case alignPercentile99 = "ALIGN_PERCENTILE_99"
        case alignPercentile95 = "ALIGN_PERCENTILE_95"
        case alignPercentile50 = "ALIGN_PERCENTILE_50"
        case alignPercentile05 = "ALIGN_PERCENTILE_05"
        case alignPercentChange = "ALIGN_PERCENT_CHANGE"
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery {
    public enum SecondaryAggregationCrossSeriesReducer: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case reduceNone = "REDUCE_NONE"
        case reduceMean = "REDUCE_MEAN"
        case reduceMin = "REDUCE_MIN"
        case reduceMax = "REDUCE_MAX"
        case reduceSum = "REDUCE_SUM"
        case reduceStddev = "REDUCE_STDDEV"
        case reduceCount = "REDUCE_COUNT"
        case reduceCountTrue = "REDUCE_COUNT_TRUE"
        case reduceCountFalse = "REDUCE_COUNT_FALSE"
        case reduceFractionTrue = "REDUCE_FRACTION_TRUE"
        case reducePercentile99 = "REDUCE_PERCENTILE_99"
        case reducePercentile95 = "REDUCE_PERCENTILE_95"
        case reducePercentile50 = "REDUCE_PERCENTILE_50"
        case reducePercentile05 = "REDUCE_PERCENTILE_05"
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery {
    public enum SecondaryAggregationPerSeriesAligner: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case alignNone = "ALIGN_NONE"
        case alignDelta = "ALIGN_DELTA"
        case alignRate = "ALIGN_RATE"
        case alignInterpolate = "ALIGN_INTERPOLATE"
        case alignNextOlder = "ALIGN_NEXT_OLDER"
        case alignMin = "ALIGN_MIN"
        case alignMax = "ALIGN_MAX"
        case alignMean = "ALIGN_MEAN"
        case alignCount = "ALIGN_COUNT"
        case alignSum = "ALIGN_SUM"
        case alignStddev = "ALIGN_STDDEV"
        case alignCountTrue = "ALIGN_COUNT_TRUE"
        case alignCountFalse = "ALIGN_COUNT_FALSE"
        case alignFractionTrue = "ALIGN_FRACTION_TRUE"
        case alignPercentile99 = "ALIGN_PERCENTILE_99"
        case alignPercentile95 = "ALIGN_PERCENTILE_95"
        case alignPercentile50 = "ALIGN_PERCENTILE_50"
        case alignPercentile05 = "ALIGN_PERCENTILE_05"
        case alignPercentChange = "ALIGN_PERCENT_CHANGE"
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full = "FULL"
        case headers = "HEADERS"
    }
}
