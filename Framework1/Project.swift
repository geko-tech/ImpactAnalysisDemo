import ProjectDescription

let project = Project(
    name: "Framework1",
    targets: [
        Target(
            name: "Framework1",
            destinations: .iOS,
            product: .framework,
            productName: "Framework1",
            bundleId: "io.geko.Framework1",
            sources: "Sources/**",
            dependencies: [
                .project(target: "Framework2-iOS", path: "../Framework2"),
            ]
        ),
        Target(
            name: "Framework1-Unit-Tests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "io.geko.Framework1Tests.unit-tests",
            sources: "Tests/**",
            dependencies: [
                .target(name: "Framework1"),
            ]
        )
    ]
)
