import ProjectDescription

let cocoapodsRepo = "https://cdn.cocoapods.org/"

let cocoapodsDependencies = CocoapodsDependencies(
    repos: [cocoapodsRepo],
    dependencies: [
        .cdn(name: "Alamofire", requirement: .exact("5.11.0"))
    ]
)

let dependencies = Dependencies(cocoapods: cocoapodsDependencies)
