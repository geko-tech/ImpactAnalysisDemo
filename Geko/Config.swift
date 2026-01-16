import ProjectDescription

extension PluginLocation {
    static func remote(name: String, version: String, os: [PluginOS] = [.macos]) -> PluginLocation {
        .remote(baseUrl: "https://github.com/geko-tech/GekoPlugins/releases/download", name: name, version: version, os: os)
    }
}

let config = Config(
    plugins: [
        // https://github.com/geko-tech/GekoPlugins/releases/download/ImpactAnalysis/1.0.0/ImpactAnalysis.macos.geko-plugin.zip
        .remote(name: "ImpactAnalysis", version: "1.0.0")
    ]
)
