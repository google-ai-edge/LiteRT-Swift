// swift-tools-version: 5.9
// Copyright 2026 Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
// https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

// Manifest of the LiteRT Swift package as published from
// https://github.com/google-ai-edge/LiteRT-Swift.

import PackageDescription

let package = Package(
  name: "LiteRT",
  platforms: [
    .iOS(.v15),
    .macOS(.v12),
  ],
  products: [
    .library(
      name: "LiteRT",
      targets: ["LiteRT"]
    ),
    .library(
      name: "LiteRT_static",
      type: .static,
      targets: ["LiteRT"]
    ),
    .library(
      name: "LiteRT_dynamic",
      type: .dynamic,
      targets: ["LiteRT"]
    ),
    .library(
      name: "LiteRtMetalAccelerator",
      targets: ["LiteRtMetalAccelerator"]
    ),
    .library(
      name: "CLiteRT_static",
      targets: ["CLiteRT_static"]
    ),
    .library(
      name: "TensorFlowLite",
      targets: ["TensorFlowLite"]
    ),
  ],
  targets: [
    // The Prebuilt Binary Target
    .binaryTarget(
      name: "CLiteRT",
      url: "https://github.com/google-ai-edge/LiteRT/releases/download/v2.5.0/CLiteRT.xcframework.zip",
      checksum: "753b84cf1cd12224937516ab2745dbb7c98b728478ad8fe88be4e1d5695ae2a3"
    ),
    .binaryTarget(
      name: "CLiteRT_mac",
      url: "https://github.com/google-ai-edge/LiteRT/releases/download/v2.5.0/CLiteRT_mac.xcframework.zip",
      checksum: "10530d8f9de5e725d0daadb3a940943646f499d59531ba155e564cad27404d89"
    ),
    // Static build of the C API for C and Objective-C consumers (iOS only).
    .binaryTarget(
      name: "CLiteRT_static",
      url: "https://github.com/google-ai-edge/LiteRT/releases/download/v2.5.0/CLiteRT_static.xcframework.zip",
      checksum: "4ca8fd238481f600aece592720921e4922176cffb6a3841d60cf7a6cce1888e2"
    ),
    // Optional GPU Accelerator Plugin Target
    .binaryTarget(
      name: "LiteRtMetalAccelerator",
      url: "https://github.com/google-ai-edge/LiteRT/releases/download/v2.5.0/LiteRtMetalAccelerator.xcframework.zip",
      checksum: "bea9413337ab8a54922d8c5a1031c22bf79cf61fcfd1c0bce7d6804d764b60d3"
    ),
    // The Swift Wrapper Target
    .target(
      name: "LiteRT",
      dependencies: [
        .target(name: "CLiteRT", condition: .when(platforms: [.iOS])),
        .target(name: "CLiteRT_mac", condition: .when(platforms: [.macOS])),
      ],
      path: "Sources/LiteRT"
    ),
    // The Prebuilt TensorFlow Lite C Binary Target
    .binaryTarget(
      name: "TensorFlowLiteC",
      url: "https://github.com/google-ai-edge/LiteRT/releases/download/v2.5.0/TensorFlowLiteC.xcframework.zip",
      checksum: "0fb8e5ff99cf2f566655f611589f8b02147670f67ed1ee9e23aa9318c8c7c0b7"
    ),
    // The TensorFlow Lite Swift Wrapper Target
    .target(
      name: "TensorFlowLite",
      dependencies: [
        .target(name: "TensorFlowLiteC", condition: .when(platforms: [.iOS])),
      ],
      path: "Sources/TensorFlowLite",
      // The Core ML and Metal delegate C libraries are not shipped in the
      // package, so the delegates that import them are left out.
      exclude: [
        "CoreMLDelegate.swift",
        "MetalDelegate.swift",
      ]
    ),
  ]
)
