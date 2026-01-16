import ProjectDescription
import ImpactAnalysis

func workspaceMappers() -> [WorkspaceMapper] {
    var mappers: [WorkspaceMapper] = []

    if let sharedTarget = pluginGenerateSharedTestTarget() {
        mappers.append(sharedTarget)
    }

    return mappers
}

func pluginGenerateSharedTestTarget() -> WorkspaceMapper? {
    return WorkspaceMapper(
        name: "ImpactAnalysis", 
        params: [
            ImpactAnalysis.Constants.generateSharedTestTargetKey: GenerateSharedTestTarget(
            installTo: "MainApp",
            targets: [
                .generate(name: "SharedTargetUnitTests", testsPattern: ".*-Unit-Tests"),
                .generate(name: "SharedTargetSnapshotTests", testsPattern: ".*-Unit-SnapshotTests"),
            ]
            ).toJSONString()
        ]
    )
}

let workspace = Workspace(
    name: "ImpactAnalysisDemo",
    projects: ["App"],
    workspaceMappers: workspaceMappers()
)