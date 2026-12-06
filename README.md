<div align="center">

<img src="Quotely/Assets.xcassets/AppIcon.appiconset/Quotely.png" width="130" alt="Quotely App Icon"/>

<h1>Quotely</h1>

<h3>Discover words. Explore perspectives. Find inspiration.</h3>

<p>
A native iOS application combining quote discovery, visual inspiration,<br/>
asynchronous networking and a custom masonry content feed.
</p>

<p>
<img src="https://img.shields.io/badge/Swift-5.0-F05138?style=for-the-badge&logo=swift&logoColor=white"/>
<img src="https://img.shields.io/badge/SwiftUI-Framework-7950C8?style=for-the-badge&logo=swift&logoColor=white"/>
<img src="https://img.shields.io/badge/iOS-18.0+-171717?style=for-the-badge&logo=apple&logoColor=white"/>
<img src="https://img.shields.io/badge/Architecture-MVVM-7950C8?style=for-the-badge"/>
</p>

<p>
<img src="https://img.shields.io/badge/Networking-REST_API-59429A?style=flat-square"/>
<img src="https://img.shields.io/badge/Concurrency-Async%2FAwait-59429A?style=flat-square"/>
<img src="https://img.shields.io/badge/Images-Unsplash-171717?style=flat-square&logo=unsplash"/>
<img src="https://img.shields.io/badge/Code_Style-SwiftLint-E8C547?style=flat-square"/>
<img src="https://img.shields.io/badge/Version-1.0-E8C547?style=flat-square"/>
</p>

<p>
<a href="#overview">Overview</a> ·
<a href="#features">Features</a> ·
<a href="#architecture">Architecture</a> ·
<a href="#masonry-layout-engine">Masonry Engine</a> ·
<a href="#networking">Networking</a> ·
<a href="#getting-started">Getting Started</a>
</p>

</div>

---

## Overview

**Quotely** is a native iOS application designed around discovering meaningful quotes and visual inspiration through a cohesive, modern interface.

Developed during my mobile application development training at Syntax Institut, the project combines multiple REST APIs, feature-oriented architecture, asynchronous data processing, persistent preferences and custom content layout logic.

The application separates presentation, state management, networking and data models into dedicated layers, providing a structured foundation for future development.

<div align="center">

<table>
<tr>
<td align="center"><h2>4</h2>Application Tabs</td>
<td align="center"><h2>2</h2>API Integrations</td>
<td align="center"><h2>3</h2>ViewModels</td>
<td align="center"><h2>19</h2>Swift Files</td>
</tr>
<tr>
<td align="center"><h2>1,450</h2>Source Lines*</td>
<td align="center"><h2>3</h2>Language Filters</td>
<td align="center"><h2>2</h2>Masonry Columns</td>
<td align="center"><h2>0</h2>External Runtime Packages Identified</td>
</tr>
</table>

<sub>*Includes comments and source documentation in the original implementation.</sub>

</div>

---

## Features

<table>
<tr>
<td width="50%" valign="top">

### 💬 Quote Discovery

- Random quotes from a REST API
- Author attribution
- Category-specific discovery
- English and German content filtering
- Pull-to-refresh
- Automatic request retry

</td>
<td width="50%" valign="top">

### 🗂️ Category Exploration

- Dynamically retrieved categories
- Adaptive grid layout
- Category-specific SF Symbols
- Reusable gradient cards
- Navigation into filtered quotes
- Refreshable content

</td>
</tr>
<tr>
<td valign="top">

### 🖼️ Visual Inspiration

- Unsplash API integration
- Asynchronous image loading
- Two-column masonry layout
- Scroll-aware incremental loading
- Alternative remote image sources
- Automatic removal of failed images

</td>
<td valign="top">

### ⚙️ Application Preferences

- Persistent language selection
- Native iOS settings interface
- Shared quote language configuration
- Reactive updates when preferences change
- English-language application interface

</td>
</tr>
<tr>
<td valign="top">

### 🔄 Network Resilience

- HTTP response validation
- Typed error definitions
- Automatic quote and category retries
- User-triggered retry actions
- Existing content preservation on selected refresh failures
- Incremental loading cooldown

</td>
<td valign="top">

### 🎨 Interface Design

- Deep-purple gradient backgrounds
- Translucent quote cards
- Rounded image tiles
- Adaptive category layouts
- Native SF Symbols
- Consistent dark appearance across discovery screens

</td>
</tr>
</table>

---

## Application Navigation

Quotely organizes its functionality into four primary destinations.

```mermaid
flowchart TD
    APP["Quotely"]
    APP --> Q["Quote"]
    APP --> C["Categories"]
    APP --> I["Inspiration"]
    APP --> S["Settings"]

    Q --> R["Random Quote"]
    C --> G["Adaptive Category Grid"]
    G --> F["Category-filtered Quotes"]
    I --> M["Masonry Image Feed"]
    M --> L["Incremental Loading"]
    S --> P["Persistent Language Preference"]

    P -.-> R
    P -.-> F

    style APP fill:#59429A,color:#fff,stroke:#E8C547
```

| Destination | Responsibility |
|---|---|
| Quote | Discover random quotes with optional language filtering |
| Categories | Browse available categories and open filtered quote views |
| Inspiration | Explore a dynamically populated image feed |
| Settings | Configure the preferred quote language |

---

## Architecture

Quotely follows a feature-oriented **Model-View-ViewModel** architecture.

Each network-driven feature has a dedicated ViewModel responsible for asynchronous operations, loading state, errors and presentation data.

```mermaid
flowchart TB
    subgraph Presentation
        QV["QuoteView"]
        CV["CategoryView"]
        IV["InspirationView"]
        SV["SettingsView"]
    end

    subgraph StateManagement
        QVM["QuoteViewModel"]
        CVM["CategoryViewModel"]
        IVM["InspirationViewModel"]
    end

    subgraph Services
        SAS["SyntaxAPIService"]
        US["UnsplashService"]
        AC["AppConfig"]
    end

    subgraph Data
        QM["Quote"]
        PM["UnsplashPhoto"]
        IM["InspirationPhotoItem"]
        LF["AppLanguageFilter"]
    end

    subgraph External
        API["Syntax Quotes API"]
        UAPI["Unsplash API"]
        CDN["Remote Image URLs"]
        PREF["AppStorage"]
    end

    QV --> QVM
    CV --> CVM
    IV --> IVM

    QVM --> SAS
    CVM --> SAS
    IVM --> US

    SAS --> API
    SAS --> QM
    US --> UAPI
    US --> AC
    US --> PM
    IVM --> IM
    IVM --> CDN

    SV --> PREF
    QV --> PREF
    QV --> LF
```

### Layer Responsibilities

| Layer | Responsibility |
|---|---|
| App | Application entry point, tab navigation and configuration |
| Core / Models | Typed API responses and presentation data |
| Core / Services | HTTP requests, JSON decoding and response validation |
| Features / Views | Declarative SwiftUI presentation |
| Features / ViewModels | Asynchronous operations and reactive feature state |
| Shared / Components | Reusable visual and error-state components |

### Reactive State Management

The network-driven ViewModels use `ObservableObject`, `@Published` and `@MainActor` to expose observable state to SwiftUI.

```swift
@MainActor
final class QuoteViewModel: ObservableObject {

    @Published var quote: Quote?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let apiService = SyntaxAPIService()
}
```

The corresponding view owns its ViewModel using `@StateObject`.

```swift
@StateObject private var viewModel = QuoteViewModel()
```

This keeps networking operations outside the main view layout while allowing the interface to react to published state changes.

---

## Masonry Layout Engine

One of the central technical features of Quotely is its custom two-column masonry layout.

Instead of assigning every image to an equally sized grid cell, the application gives each image card one of several presentation aspect ratios and distributes cards according to the estimated accumulated height of each column.

### Layout Algorithm

```mermaid
flowchart TD
    A["Photo collection changes"] --> B["Initialize two empty columns"]
    B --> C["Read next photo"]
    C --> D["Estimate height: 1 / aspect ratio"]
    D --> E{"Left column shorter or equal?"}

    E -->|Yes| F["Append to left column"]
    E -->|No| G["Append to right column"]

    F --> H["Update left estimated height"]
    G --> I["Update right estimated height"]

    H --> J{"More photos?"}
    I --> J

    J -->|Yes| C
    J -->|No| K["Publish both columns"]
    K --> L["Render two LazyVStacks"]

    style K fill:#59429A,color:#fff
```

### Implementation

```swift
private func rebuildMasonryColumns() {
    var left: [InspirationPhotoItem] = []
    var right: [InspirationPhotoItem] = []

    var leftHeight: CGFloat = 0
    var rightHeight: CGFloat = 0

    for item in photoItems {
        let estimatedHeight = 1 / item.aspectRatio

        if leftHeight <= rightHeight {
            left.append(item)
            leftHeight += estimatedHeight
        } else {
            right.append(item)
            rightHeight += estimatedHeight
        }
    }

    leftColumnItems = left
    rightColumnItems = right
}
```

The algorithm performs a single pass through the photo collection, giving it linear time complexity, **O(n)**, for each complete column rebuild.

### Presentation Ratios

| Aspect Ratio | Card Appearance |
|---:|---|
| 0.78 | Tall portrait |
| 0.90 | Compact portrait |
| 1.00 | Square |
| 1.12 | Compact landscape |
| 1.25 | Wide landscape |

These ratios are assigned by the presentation model rather than derived from the original image dimensions.

### Layout Recalculation

```swift
@Published var photoItems: [InspirationPhotoItem] = [] {
    didSet {
        rebuildMasonryColumns()
    }
}
```

Column distribution is recalculated when the photo collection changes rather than directly inside the SwiftUI view body.

The published column collections are then rendered through two independent `LazyVStack` containers.

---

## Incremental Content Loading

The inspiration feed uses the iOS 18 scroll geometry API to detect when the user approaches the bottom of the content.

Unlike an approach that relies exclusively on individual card appearance events, Quotely evaluates the actual scroll position.

```swift
.onScrollGeometryChange(
    for: Bool.self,
    of: { geometry in
        let preloadDistance: CGFloat = 240

        let threshold = max(
            0,
            geometry.contentSize.height
                - geometry.containerSize.height
                - preloadDistance
        )

        return geometry.contentOffset.y > threshold
            && geometry.contentOffset.y > 0
    },
    action: { wasNearBottom, isNearBottom in
        guard !wasNearBottom, isNearBottom else { return }

        Task {
            await viewModel.loadMore()
        }
    }
)
```

### Loading Configuration

| Parameter | Value |
|---|---:|
| Initial image request | 10 |
| Incremental image request | 8 |
| Refresh image request | 10 |
| Preload distance | 240 pt |
| Successful load-more cooldown | 1.5 seconds |
| Unsplash request timeout | 15 seconds |

```mermaid
flowchart TD
    A["User scrolls"] --> B{"Entered preload region?"}
    B -->|No| A
    B -->|Yes| C{"Already loading or refreshing?"}

    C -->|Yes| D["Skip request"]
    C -->|No| E{"Cooldown elapsed?"}

    E -->|No| D
    E -->|Yes| F["Request more images"]

    F --> G{"Items available?"}
    G -->|Yes| H["Append photo items"]
    G -->|No| I["Keep existing content"]

    H --> J["Rebuild masonry columns"]
    J --> K["Update feed"]
```

The feed uses state flags and a cooldown to reduce redundant requests. These safeguards do not constitute a complete request cancellation or synchronization system.

---

## Networking

Quotely integrates two independent REST API services using Foundation's `URLSession`.

### API Overview

| Service | Purpose | Authentication |
|---|---|---|
| Syntax Institut API | Quotes and categories | No API key configured in the implementation |
| Unsplash API | Random inspiration photos | Unsplash Access Key |
| Unsplash image URLs | Alternative image source | No separate API key used |

### Syntax API

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/quotes` | Retrieve a quote |
| GET | `/categories` | Retrieve available categories |

The quote request supports the following query parameters:

| Parameter | Purpose |
|---|---|
| `limit` | Restrict the response to one quote |
| `language` | Optional English or German filter |
| `category` | Optional category filter |
| `nonce` | Timestamp-based cache-busting value |

Requests are constructed with `URLComponents` and `URLQueryItem`, avoiding manual concatenation of filter parameters.

### Unsplash API

The inspiration service requests random portrait-oriented photos from:

```text
GET /photos/random
```

| Parameter | Value |
|---|---|
| `count` | Configurable image count |
| `query` | quotes |
| `orientation` | portrait |

The access key is supplied through an authorization header.

```swift
request.setValue(
    "Client-ID \(accessKey)",
    forHTTPHeaderField: "Authorization"
)

request.setValue(
    "v1",
    forHTTPHeaderField: "Accept-Version"
)
```

Both API services validate HTTP status codes before decoding their responses.

---

## Request Lifecycle

```mermaid
sequenceDiagram
    participant View as SwiftUI View
    participant VM as ViewModel
    participant Service as API Service
    participant API as REST API

    View->>VM: Request content
    VM->>VM: Set loading state
    VM->>Service: Async request
    Service->>API: HTTP GET
    API-->>Service: JSON response
    Service->>Service: Validate and decode

    alt Successful request
        Service-->>VM: Typed data
        VM->>VM: Publish content
        VM-->>View: Render updated state
    else Quote or category request fails
        Service-->>VM: Error
        VM->>VM: Wait 250 ms
        VM->>Service: Retry once
        Service-->>VM: Data or error
        VM-->>View: Update content or error state
    end
```

### Automatic Retry

Quote and category requests include a single automatic retry after a short delay.

```swift
do {
    return try await apiService.fetchCategories()
} catch {
    try await Task.sleep(nanoseconds: 250_000_000)
    return try await apiService.fetchCategories()
}
```

Pull-to-refresh operations for these features preserve existing content when a refresh request fails.

---

## Image Fallback Strategy

The inspiration feature includes an alternative remote image source when the Unsplash API request fails, returns no usable items or lacks an access key.

```mermaid
flowchart TD
    A["Request inspiration photos"] --> B["Unsplash API"]
    B --> C{"Usable photo items?"}

    C -->|Yes| D["Map API response"]
    C -->|No| E["Select from fallback URL pool"]

    E --> F["Shuffle predefined remote images"]
    F --> G["Apply image size parameters"]

    D --> H["Create presentation items"]
    G --> H

    H --> I["Display with AsyncImage"]
    I --> J{"Image loaded?"}

    J -->|Yes| K["Render image card"]
    J -->|No| L["Remove failed photo"]
    L --> M["Rebuild masonry layout"]
```

The fallback pool contains 12 predefined Unsplash image URLs.

Fallback requests use image transformation parameters including:

```text
auto=format
fit=crop
w=420
h=620
q=70
```

This provides an alternative to the authenticated API request without requiring a second image provider.

**The fallback is not offline functionality.** Both the primary image feed and fallback images require network access.

### Failed Image Handling

Each inspiration card reports a loading failure only once.

```swift
private func notifyFailureOnce() {
    if didReportFailure { return }

    didReportFailure = true
    onImageFailure()
}
```

The ViewModel removes the corresponding item and recalculates the masonry columns.

---

## Data Models

```mermaid
classDiagram
    class Quote {
        +String id
        +String text
        +String author
        +String category
        +String language
    }

    class UnsplashPhoto {
        +String id
        +String? altDescription
        +PhotoURLs urls
    }

    class PhotoURLs {
        +String small
    }

    class InspirationPhotoItem {
        +UUID id
        +URL imageURL
        +CGFloat aspectRatio
    }

    class AppLanguageFilter {
        <<enumeration>>
        ALL
        EN
        DE
    }

    UnsplashPhoto *-- PhotoURLs
    UnsplashPhoto ..> InspirationPhotoItem : mapped into
```

### Quote Model

```swift
struct Quote: Codable {
    let id: String
    let text: String
    let author: String
    let category: String
    let language: String
}
```

### API-to-Presentation Mapping

The inspiration feature separates the remote response model from the UI-specific presentation model.

| Remote Model | Presentation Model |
|---|---|
| API photo identifier | Locally generated UUID |
| Small image URL string | Parsed URL |
| Optional alternative description | Not currently presented |
| Remote image metadata | Assigned card aspect ratio |

This allows the layout engine to operate on a lightweight presentation model without depending directly on the full API response structure.

---

## Language Preferences

Quotely supports three quote language filters.

| Option | API Value | Behavior |
|---|---|---|
| ALL | No language parameter | Unfiltered quote discovery |
| EN | EN | English quotes |
| DE | DE | German quotes |

The preference is persisted through `@AppStorage`.

```swift
@AppStorage("app_language_filter")
private var appLanguageRaw = AppLanguageFilter.all.rawValue
```

The shared language model converts the selected preference into an optional API parameter.

```swift
enum AppLanguageFilter: String, CaseIterable, Identifiable {
    case all = "ALL"
    case en = "EN"
    case de = "DE"

    var id: String { rawValue }

    var title: String { rawValue }

    var apiValue: String? {
        self == .all ? nil : rawValue
    }
}
```

Quote views observe changes to the stored preference and request updated content.

The language setting filters quote content rather than translating the entire application interface.

---

## Interface Design

Quotely uses a consistent visual language across its content discovery screens.

| Design Element | Implementation |
|---|---|
| Background | Deep-purple, purple and gray linear gradient |
| Quote cards | Translucent white surfaces |
| Category cards | Purple gradients with semantic SF Symbols |
| Inspiration cards | Remote photography with rounded clipping |
| Borders | Subtle translucent white strokes |
| Typography | Native SwiftUI system typography |
| Navigation | TabView and NavigationStack |
| Appearance | Dark discovery screens |
| Error states | Reusable retry component |

### Shared Gradient

```swift
LinearGradient(
    colors: [
        Color("syntaxDeepPurple"),
        Color("syntaxPurple").opacity(0.8),
        Color("syntaxGray")
    ],
    startPoint: .topLeading,
    endPoint: .bottomTrailing
)
.ignoresSafeArea()
```

### Reusable Components

| Component | Responsibility |
|---|---|
| QuoteCardView | Quote text and author presentation |
| CategoryCardView | Semantic category tile |
| InspirationCardView | Asynchronous image presentation |
| RetryStateView | Error message and retry action |
| SyntaxGradientBackground | Shared discovery-screen background |

### Category Icon Mapping

| Category | SF Symbol |
|---|---|
| Motivation | `bolt.heart.fill` |
| Life | `globe.europe.africa.fill` |
| Love | `heart.fill` |
| Wisdom | `brain.head.profile` |
| Success | `trophy.fill` |
| Happiness | `face.smiling.fill` |
| Courage | `flame.fill` |
| Friendship | `person.2.fill` |
| Education | `book.fill` |
| Future | `sparkles` |

Unknown categories use a generic quote bubble symbol.

The category grid adapts to the available display width using flexible card sizes between 150 and 220 points.

---

## Technology Stack

| Technology | Application |
|---|---|
| Swift | Primary programming language |
| SwiftUI | Declarative user interface |
| Foundation | Networking, URLs and JSON processing |
| CoreGraphics | Layout geometry and aspect ratios |
| URLSession | Asynchronous HTTP requests |
| Codable | Typed JSON decoding |
| Swift Concurrency | Async/await and asynchronous tasks |
| MainActor | UI-facing state isolation |
| ObservableObject | Observable ViewModels |
| AppStorage | Persistent user preferences |
| AsyncImage | Remote image loading |
| SF Symbols | Native interface iconography |
| XCConfig | Build-time configuration |
| SwiftLint | Configurable source-code linting |
| Xcode | Development environment |

### Build Configuration

| Property | Value |
|---|---|
| Platform | iOS |
| Minimum deployment target | iOS 18.0 |
| Target device family | iPhone |
| Swift language mode | 5.0 |
| Marketing version | 1.0 |
| External runtime packages | None identified |
| Architecture | Feature-oriented MVVM |

---

## Project Structure

```text
Quotely/
├── App/
│   ├── QuotelyApp.swift
│   └── AppConfig.swift
│
├── Core/
│   ├── Models/
│   │   ├── AppLanguageFilter.swift
│   │   ├── Quote.swift
│   │   ├── InspirationPhotoItem.swift
│   │   └── UnsplashPhoto.swift
│   │
│   └── Services/
│       ├── SyntaxAPIService.swift
│       └── UnsplashService.swift
│
├── Features/
│   ├── Quote/
│   │   ├── QuoteView.swift
│   │   ├── QuoteViewModel.swift
│   │   └── QuoteCardView.swift
│   │
│   ├── Category/
│   │   ├── CategoryView.swift
│   │   ├── CategoryViewModel.swift
│   │   └── CategoryCardView.swift
│   │
│   ├── Inspiration/
│   │   ├── InspirationView.swift
│   │   ├── InspirationViewModel.swift
│   │   └── InspirationCardView.swift
│   │
│   └── Settings/
│       └── SettingsView.swift
│
├── Shared/
│   └── Components/
│       ├── RetryStateView.swift
│       └── SyntaxGradientBackground.swift
│
├── Assets.xcassets/
└── Info.plist

Config/
├── App.xcconfig
├── Secrets.default.xcconfig
└── Secrets.local.xcconfig     # Local, ignored by Git

Quotely.xcodeproj/
.swiftlint.yml
.gitignore
README.md
```

---

## Configuration Management

The project separates default configuration from developer-specific local configuration.

```mermaid
flowchart LR
    A["Secrets.default.xcconfig"] --> C["App.xcconfig"]
    B["Secrets.local.xcconfig"] --> C
    C --> D["Xcode Build Settings"]
    D --> E["Application Info.plist"]
    E --> F["AppConfig"]
    F --> G["UnsplashService"]
```

The local configuration file is excluded from Git.

```xcconfig
#include "Secrets.default.xcconfig"
#include? "Secrets.local.xcconfig"
```

`AppConfig` reads the Unsplash Access Key from the built application's configuration and rejects empty values and recognized placeholders.

This configuration approach helps avoid committing local credentials, but values embedded in a compiled iOS application can still be extracted.

Private API secrets must not be embedded in a distributed client application.

---

## Getting Started

### Requirements

- macOS with Xcode 16 or newer
- iOS 18 SDK or newer
- iPhone simulator or compatible physical device
- Internet connection
- Optional Unsplash developer Access Key

### Clone the Repository

```bash
git clone https://github.com/arj4ng/Quotely.git
cd Quotely
```

### Configure Unsplash

Create a local configuration file:

```bash
printf 'UNSPLASH_ACCESS_KEY = YOUR_UNSPLASH_ACCESS_KEY\n' \
    > Config/Secrets.local.xcconfig
```

Replace the placeholder with your own Unsplash Access Key.

The application includes an alternative remote image pool when the authenticated Unsplash request is unavailable.

Do not add private Unsplash Secret Keys to the application configuration.

### Open the Project

```bash
open Quotely.xcodeproj
```

1. Select the Quotely application scheme.
2. Select an iPhone simulator running iOS 18 or newer.
3. Build and run using `Command + R`.

### Explore the Application

- Pull down on the Quote screen to request another quote.
- Browse categories and select a topic.
- Scroll through the inspiration feed to trigger incremental loading.
- Change the preferred quote language in Settings.
- Explore the loading and retry states when network requests fail.

---

## Engineering Concepts

| Concept | Implementation |
|---|---|
| Separation of concerns | Dedicated models, services, views and ViewModels |
| Reactive programming | Published state observed by SwiftUI |
| Structured data modeling | Codable API response models |
| Asynchronous programming | Async/await networking |
| Main-thread isolation | MainActor ViewModels |
| Algorithm design | Greedy masonry column distribution |
| Complexity analysis | Linear-time column rebuilding |
| Request throttling | Loading flags and cooldown |
| Scroll geometry | Position-aware content preloading |
| Error recovery | Retry actions and fallback sources |
| Configuration management | Local XCConfig overrides |
| Component reuse | Shared backgrounds and presentation components |
| Preference persistence | AppStorage |
| Adaptive UI | Flexible category grid |
| Code quality tooling | SwiftLint configuration |

---

## Development Progression

Quotely represents a transition from local SwiftUI applications toward network-driven mobile software.

| Stage | Focus |
|---|---|
| Data Modeling | Mapping JSON responses into Swift types |
| API Integration | Asynchronous quote and category requests |
| Interface Development | Quote cards and adaptive category navigation |
| Visual Discovery | Unsplash integration and image presentation |
| Architecture | Dedicated feature ViewModels |
| Layout Engineering | Masonry distribution and scroll geometry |
| Resilience | Retry handling, fallback images and loading safeguards |
| Configuration | Local API configuration and persistent preferences |

The original repository history contains five commits, including the initial classroom commit.

---

## Development Considerations

Quotely is an educational application and is not presented as a production-hardened release.

Potential improvements include:

- Remove the temporary Syntax API certificate-validation bypass.
- Restrict App Transport Security configuration.
- Remove unused private credential fields from the application bundle.
- Add request cancellation and stale-response protection.
- Deduplicate inspiration photos across incremental requests.
- Introduce stable photo identifiers.
- Use original image dimensions for masonry calculations.
- Improve empty-feed and refresh-error presentation.
- Add photographer attribution and applicable Unsplash API compliance.
- Introduce protocol-based service dependency injection.
- Add unit tests for networking and masonry distribution.
- Implement accessibility improvements and Dynamic Type support.
- Add quote favorites and persistent content storage.

### Security Note

The original training implementation contains a temporary, host-specific TLS trust workaround for the Syntax Institut API.

This bypasses normal certificate validation for that service and must be removed before production use.

Local configuration files help protect credentials from accidental source-control exposure, but they do not make embedded client-side secrets confidential.

### Project Scope

Quotely demonstrates native iOS application development, REST API consumption, asynchronous state management, custom layout algorithms and reusable interface design.

It does not implement offline content storage, user authentication, cloud synchronization or a production backend.

External content availability depends on the respective API providers.

---

## Related Portfolio Projects

| Project | Focus |
|---|---|
| [SwiftUI Resume](https://github.com/arj4ng/SwiftUI-Resume) | Reusable SwiftUI components and interface design |
| [SmartHome](https://github.com/arj4ng/SmartHome) | Reactive state and custom visualization |
| [Gotham RPG](https://github.com/arj4ng/GothamRPG) | Object-oriented architecture and application logic |

---

## Author

<div align="center">

<strong>Arjang Khademi</strong>

Software Development · Mobile Applications · UI Engineering

<a href="https://github.com/arj4ng">
<img src="https://img.shields.io/badge/GitHub-arj4ng-181717?style=for-the-badge&logo=github"/>
</a>

<a href="https://www.linkedin.com/in/arjangkhdm/">
<img src="https://img.shields.io/badge/LinkedIn-Arjang_Khademi-0A66C2?style=for-the-badge&logo=linkedin"/>
</a>

<p>
Developed as part of the mobile application development program<br/>
at Syntax Institut, March 2026.
</p>

<br/>

<img src="https://img.shields.io/badge/Built_with-SwiftUI-7950C8?style=flat-square&logo=swift&logoColor=white"/>

</div>
