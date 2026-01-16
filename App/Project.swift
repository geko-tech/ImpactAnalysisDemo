import ProjectDescription

let project = Project(
    name: "MainApp",
    targets: [
        Target(
            name: "App",
            destinations: .iOS,
            product: .app,
            bundleId: "io.geko.App",
            sources: "Sources/**",
            dependencies: [
                .project(target: "Framework1", path: "../Framework1"),
                .project(target: "Framework2-iOS", path: "../Framework2"),
            ]
        ),
        Target(
            name: "App-Unit-Tests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "io.geko.AppTests",
            sources: "Tests/**",
            dependencies: [
                .target(name: "App"),
            ]
        )
    ]
)
