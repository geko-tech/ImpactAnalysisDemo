import ProjectDescription

let project = Project(
    name: "Framework2",
    targets: [
        Target(
            name: "Framework2-iOS",
            destinations: .iOS,
            product: .framework,
            productName: "Framework2",
            bundleId: "io.geko.Framework2",
            sources: "Sources/**"
        ),
        Target(
            name: "Framework2-Unit-Tests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "io.geko.Framework2Tests.unit-tests",
            sources: "Tests/**",
            dependencies: [
                .target(name: "Framework2-iOS"),
            ]
        )
    ]
)
