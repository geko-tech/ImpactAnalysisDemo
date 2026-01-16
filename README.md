# ImpactAnalysisDemo

## Example 1

Steps:
- make any change to the file `Framework1/Sources/Framework1File.swift`
- `geko fetch`
- `GEKO_IMPACT_ANALYSIS_DEBUG=true GEKO_PLUGIN_IMPACT_ANALYSIS_ENABLED=true geko generate`
- run `SharedTargetUnitTests` in Xcode

As a result, only tests from `Framework1FileTests.swift` will be run.

## Example 2

Steps:
- make any change to the file `Framework2/Sources/Framework2File.swift`
- `geko fetch`
- `GEKO_IMPACT_ANALYSIS_DEBUG=true GEKO_PLUGIN_IMPACT_ANALYSIS_ENABLED=true geko generate`
- run `SharedTargetUnitTests` in Xcode

As a result, tests from `Framework1FileTests.swift` and `Framework2FileTests.swift` will be run, since `Framework1` depends on `Framework2`.