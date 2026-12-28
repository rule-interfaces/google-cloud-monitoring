import JSON
import JSON_Macros

extension Google.CloudMonitoring.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.CloudMonitoring.Failure.Explanation
    }
}
