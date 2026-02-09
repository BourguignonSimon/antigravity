# ADR-001: Flutter + Rust Bridge (V2) as Foundation

## Status
Accepted

## Context
We need a cross-platform mobile architecture where biometric processing logic
can run identically on-device (offline) and in the cloud, with zero-latency
FFI for slider interactions.

## Decision
Use Flutter + flutter_rust_bridge V2 to share a Rust "shared brain" core
between the mobile client and backend services.

## Consequences
- All biometric math, conflict resolution, and adaptation logic lives in Rust.
- The Flutter layer is "thin" -- presentation and state management only.
- Protobuf is the data exchange format (no manual JSON mapping).
- Build complexity increases (Rust toolchain required).
