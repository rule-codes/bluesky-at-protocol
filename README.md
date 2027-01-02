# bluesky-at-protocol

Not affiliated with or endorsed by Bluesky.

The AT Protocol specification's identifiers (handle, NSID, TID, record key, AT URI, space reference, CID) as checked types.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/bluesky-at-protocol", branch: "main")`
- `.product(name: "Bluesky AT Protocol", package: "bluesky-at-protocol")`
- `.product(name: "Bluesky AT Protocol JSON", package: "bluesky-at-protocol")`, which needs `traits: ["JSON"]` on the `.package` line
- `.product(name: "Bluesky AT Protocol Form", package: "bluesky-at-protocol")`, which needs `traits: ["Form"]` on the `.package` line

## Products

- `Bluesky AT Protocol` (library)
- `Bluesky AT Protocol JSON` (library)
- `Bluesky AT Protocol Form` (library)

## Traits

- `JSON`
- `Form`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Bluesky_AT_Protocol

- `Bluesky.ATProtocol` (enum)
- `Bluesky.ATProtocol.CID` (struct)
- `Bluesky.ATProtocol.CID.Content` (enum)
- `Bluesky.ATProtocol.Error` (enum)
- `Bluesky.ATProtocol.Handle` (struct)
- `Bluesky.ATProtocol.Identifier` (enum)
- `Bluesky.ATProtocol.NSID` (struct)
- `Bluesky.ATProtocol.Record` (enum)
- `Bluesky.ATProtocol.Record.Key` (struct)
- `Bluesky.ATProtocol.Space` (enum)
- `Bluesky.ATProtocol.Space.Reference` (struct)
- `Bluesky.ATProtocol.TID` (struct)
- `Bluesky.ATProtocol.URI` (struct)

## Left out

- Everything of the [AT Protocol specification](https://atproto.com/specs/atp), as published on 25 December 2026, but its identifiers: The package holds the identifiers handle, NSID, TID, record key, AT URI, space reference and CID as checked types; each limit of these types is the one that edition states.
