// swift-tools-version: 6.0
//
// NewEraNucleo: protocolo y cifrado del cartero para la app del reloj
// (watchOS), idéntico byte a byte al de la app Flutter (`app/lib/core/cripto`,
// `app/lib/core/sync`, `app/lib/core/avisos`). Solo Foundation y CryptoKit.
// macOS está para poder correr `swift test` en el Mac de la CI.

import PackageDescription

let package = Package(
    name: "NewEraNucleo",
    platforms: [
        .watchOS(.v11),
        .iOS(.v18),
        .macOS(.v15),
    ],
    products: [
        .library(name: "NewEraNucleo", targets: ["NewEraNucleo"]),
    ],
    targets: [
        .target(name: "NewEraNucleo"),
        .testTarget(
            name: "NewEraNucleoTests",
            dependencies: ["NewEraNucleo"],
            resources: [.copy("vectores.json"), .copy("horarios.json")]
        ),
    ]
)
