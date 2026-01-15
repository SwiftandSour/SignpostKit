# SignpostKit

**SignpostKit** is a lightweight Swift package that makes **performance debugging with Instruments (OS Signposts)** effortless by combining:

- a small **runtime wrapper** around `OSSignposter`
- **Swift macros** for zero-boilerplate measurement
- an optional **type-level macro** to automatically measure all methods in a class

Designed for **Xcode 16+ / Swift 6**.

Packge was created as a part of a blog post at: 

---

## Features

- 📊 Measure execution time using **Instruments → Points of Interest**
- 🧠 No manual `begin/end` calls
- 🧩 Macros that scale from **single blocks** to **entire classes**
- 🚀 Minimal overhead, easy to disable in Release builds
- 📦 One-import setup via an umbrella module

---

## Requirements

- Xcode **16 or newer**
- Swift **6 language mode**
- iOS 15+ / macOS 13+

---

## Installation

Add the package using **Swift Package Manager**.

When Xcode asks which products to add, select **SignpostKit only**.

```swift
import SignpostKit
```

---

## Usage

### Measure a block

```swift
let value = #measure("Decode JSON") {
    try decode(data)
}
```

### Measure all methods in a class

```swift
@OSSignpostMeasure
final class DashboardViewModel {
    func load() async throws {}
    func parse() {}
}
```

### Ignore a method

```swift
@OSSignpostIgnore
func helper() {}
```


---

## Viewing in Instruments

1. Run the app
2. Product → Profile
3. Choose **Points of Interest**
4. Inspect signposts by name

---

## Notes

- Current version does **not** support custom subsystem/category
- Macros require macOS during build
- Swift 6 language mode is required

---

## License

MIT
