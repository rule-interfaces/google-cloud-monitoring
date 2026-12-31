public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudMonitoring.Path.Project {
    public struct TimeSeries: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let projectId: String
    }
}

extension Google.CloudMonitoring.Path.Project {
    public var timeSeries: Google.CloudMonitoring.Path.Project.TimeSeries { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudMonitoring.Path.Project.TimeSeries {
    public func list(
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
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListTimeSeriesResponse {
        try await self.contract.projects.timeSeries.list(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.ListQuery(
                aggregationAlignmentPeriod: aggregationAlignmentPeriod,
                aggregationCrossSeriesReducer: aggregationCrossSeriesReducer,
                aggregationGroupByFields: aggregationGroupByFields,
                aggregationPerSeriesAligner: aggregationPerSeriesAligner,
                filter: filter,
                intervalEndTime: intervalEndTime,
                intervalStartTime: intervalStartTime,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                secondaryAggregationAlignmentPeriod: secondaryAggregationAlignmentPeriod,
                secondaryAggregationCrossSeriesReducer: secondaryAggregationCrossSeriesReducer,
                secondaryAggregationGroupByFields: secondaryAggregationGroupByFields,
                secondaryAggregationPerSeriesAligner: secondaryAggregationPerSeriesAligner,
                view: view,
                fields: fields
            )
        )
    }

    public func create(timeSeries: [Google.CloudMonitoring.TimeSeries]) async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.projects.timeSeries.create(projectId: self.projectId, GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Create(timeSeries: timeSeries))
    }

    public func createService(timeSeries: [Google.CloudMonitoring.TimeSeries]) async throws(Google.CloudMonitoring.Failure) {
        try await self.contract.projects.timeSeries.createService(projectId: self.projectId, GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.CreateService(timeSeries: timeSeries))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func query(
        query: String,
        fields: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.QueryTimeSeriesResponse {
        try await self.contract.projects.timeSeries.query(
            projectId: self.projectId,
            GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Query2(fields: fields),
            GoogleCloudMonitoringContracts.API.Projects.TimeSeries.Request.Query(query: query, pageSize: pageSize, pageToken: pageToken)
        )
    }
}
