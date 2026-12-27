# ietf-rfc-6238

Use this package for time-based one-time passwords (TOTP), the codes of authenticator apps, either to generate them or to check one a person typed.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-6238", branch: "main")`
- `.product(name: "IETF RFC 6238", package: "ietf-rfc-6238")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 6238` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_6238

- `IETF.RFC.6238` (enum)
- `IETF.RFC.6238.Algorithm` (enum)
- `IETF.RFC.6238.Error` (enum)
- `IETF.RFC.6238.TOTP` (struct)
