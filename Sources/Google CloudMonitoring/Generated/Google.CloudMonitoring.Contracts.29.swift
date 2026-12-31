public import Coder
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudMonitoring.Path.Organization {
    public struct TimeSeries: Sendable {
        package let contract: GoogleCloudMonitoringContracts.API
        package let organizationId: String
    }
}

extension Google.CloudMonitoring.Path.Organization {
    public var timeSeries: Google.CloudMonitoring.Path.Organization.TimeSeries { .init(contract: contract, organizationId: organizationId) }
}

extension Google.CloudMonitoring.Path.Organization.TimeSeries {
    public func list(
        aggregationAlignmentPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        aggregationCrossSeriesReducer: GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.AggregationCrossSeriesReducer? = nil,
        aggregationGroupByFields: [String]? = nil,
        aggregationPerSeriesAligner: GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.AggregationPerSeriesAligner? = nil,
        filter: String? = nil,
        intervalEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        intervalStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        secondaryAggregationAlignmentPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        secondaryAggregationCrossSeriesReducer: GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.SecondaryAggregationCrossSeriesReducer? = nil,
        secondaryAggregationGroupByFields: [String]? = nil,
        secondaryAggregationPerSeriesAligner: GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.SecondaryAggregationPerSeriesAligner? = nil,
        view: GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListTimeSeriesResponse {
        try await self.contract.organizations.timeSeries.list(
            organizationId: self.organizationId,
            GoogleCloudMonitoringContracts.API.Organizations.TimeSeries.Request.ListQuery(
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
}
