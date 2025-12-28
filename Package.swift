// swift-tools-version: 5.8

// Have to keep swift-tools-version as 5.8 due to copy swift-argument-parser sources

import PackageDescription

let package = Package(
	name: "spmgen",
	products: [
		.plugin(
			name: "spmgen-plugin",
			targets: ["spmgen-plugin"]
		),
		.library(
			name: "spmgen_client",
			targets: ["spmgen-client"]
		),
		.library(
			name: "SPMGenCore",
			targets: ["SPMGenCore"]
		)
	],
	targets: [
		.plugin(
			name: "spmgen-plugin",
			capability: .buildTool(),
			dependencies: [
				.target(name: "spmgen")
			]
		),
		.executableTarget(
			name: "spmgen",
			dependencies: [
				.target(name: "spmgen-client"),
				.target(name: "ArgumentParser")
			],
			path: "Sources/spmgen-cli"
		),
		.target(
			name: "spmgen-client",
			dependencies: [
				.target(name: "SPMGenCore"),
			],
			path: "Sources/spmgen-client"
		),
		.target(
			name: "SPMGenCore",
			path: "Sources/spmgen-core"
		),
		.testTarget(
			name: "SPMGenClientTests",
			dependencies: [
				.target(name: "spmgen-client")
			],
			exclude: [
				"_Resources"
			]
		),

		// Copy swift-argument-parser sources 🤡
		// Workaround for https://github.com/swiftlang/swift-build/issues/570

		.target(
			name: "ArgumentParser",
			dependencies: ["ArgumentParserToolInfo"],
			exclude: ["CMakeLists.txt"],
			swiftSettings: [
				.enableExperimentalFeature("StrictConcurrency"),
			]
		),
		.target(
			name: "ArgumentParserToolInfo",
			dependencies: [ ],
			exclude: ["CMakeLists.txt"]
		),
	]
)
