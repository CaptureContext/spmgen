# spmgen

Code generator for Swift.


> [!IMPORTANT]
> _spmgen is a previous version of our new tool [capturecontext/package-resources-cli](https://github.com/capturecontext/package-resources-cli)_
> 
> - _`4.0.0` is not available, use package-resources-cli `1.0.0` instead_

## Installation

### Makefile

```bash
# Download repo
git clone https://github.com/capturecontext/spmgen.git

# Navigate to repo directory
cd spmgen

# Build and install globally using Make
# See Makefile for more options
make install

# You can also delete spmgen using `make uninstall` command
```

## Resources command

spmgen provides static resource factories for various resource types.

Supported resources:

| Resource           | Extensions        | Is reliable |
| ------------------ | ----------------- | ----------- |
| ColorResource      | `.xcassets`       | true        |
| FontResource       | `.ttf` `.otf`     | true        |
| ImageResource      | `.xcassets`       | true        |
| NibResource        | `.xib`            | not used    |
| StoryboardResource | `.storyboard`     | not used    |
| SCNSceneResource   | `.scnassets/.scn` | true        |

Todos:

- [ ] Localized strings support
- [ ] Configuration file support
- [ ] Excludes support
- [ ] Filesystem expressions support
- [ ] Resources validation

## Integration

> You can try SwiftPM Plugin but it's still experimental, so here is the recommended way

Add [PackageResources](https://github.com/capturecontext/swift-package-resources) dependency to your package

```swift
.package(
  name: "swift-package-resources",
  url: "https://github.com/capturecontext/swift-package-resources.git", 
  .upToNextMajor(from: "3.0.0")
)
```

Create `Resources` target with a following structure

```plaintext
Sources
  Resources
    Resources
      <#Assets#>
```

Specify resource processing and add PackageResources dependency to your target

```swift
.target(
  name: "MyTarget",
  dependencies: [
    .product(
      name: "PackageResources",
      package: "swift-package-resources"
    )
  ],
  resources: [
    <#Declare resources#>
  ]
)
```

Add a script to your `Run Script` target build phases

```bash
spmgen resources "$SRCROOT/Sources/MyTarget/Resources" \
  --output "$SRCROOT/Sources/Resources/Resources.generated.swift" \
  --indentor " " \
  --tab-size 2
  
# You can replace "$SRCROOT/Sources/MyTarget/Resources"
# with your own path to resources
# You can add other targets and just remember to add a script
```

<p align=center><b>Another integration example can be found <a href="https://github.com/capturecontext/basic-ios-template">here<b/></p>

## Usage

Import your `<#Project#>Resources` package and initialize objects using `.resource()` static factory

```swift
import Resources
import UIKit

let label = UILabel()
label.backgroundColor = .resource(.accentColor)
label.textColor = .resource(.primaryText)
label.font = .primary(ofSize: 12, weight: .semibold, style: .italic)

let imageView = UIImageView(image: .resource(.logo))
```

> **Note: Fonts require additional setup**
>
> For example you want to add `Monsterrat` and `Arimo` fonts with different styles
>
> - Download fonts and add them to `Sources/<#Project#>Resources/Resources` folder
>
> - Add a static factories for your custom fonts (_[Example](https://gist.github.com/maximkrouk/5bcccc5db12f0347676be5a776c309a8)_)
> - Register custom fonts on app launch (_in AppDelegate, for example_) 
>   - `UIFont.bootstrap()` if you are using code from the example above.
