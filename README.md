# google-cloud-monitoring

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Google's Cloud Monitoring API as one typed Swift interface.

## Left out

- `Type`, `Field`, `Option`, `SourceContext`, `OperationMetadata`, `SpanContext` and `DroppedLabels`: the description declares these messages, and no operation takes or gives them by name. An exemplar's attachments are read as open JSON.
- The queries of the Monitoring Query Language are sent and read as the description gives them; the language itself has no type here.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/monitoring.v3.json`](https://github.com/googleapis/discovery-artifact-manager/blob/cd22e271ccf49cf7b237ed6b74b357069da70b12/discoveries/monitoring.v3.json) of googleapis/discovery-artifact-manager, revision 20260129, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google CloudMonitoring Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
