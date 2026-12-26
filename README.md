# bluesky-at-protocol

Use this package when you read, check or write an identifier of the AT Protocol: a handle, an NSID, a TID, a record key, an AT URI, a space reference or a CID.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/bluesky-at-protocol", branch: "main")`
- `.product(name: "Bluesky AT Protocol", package: "bluesky-at-protocol")`
- `.product(name: "Bluesky AT Protocol JSON", package: "bluesky-at-protocol")`, which needs `traits: ["JSON"]` on the `.package` line
- `.product(name: "Bluesky AT Protocol Form", package: "bluesky-at-protocol")`, which needs `traits: ["Form"]`

## Products

- `Bluesky AT Protocol` (library)
- `Bluesky AT Protocol JSON` (library), each identifier as a JSON string
- `Bluesky AT Protocol Form` (library), each identifier as a form value

## Traits

- `JSON`
- `Form`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Editions

The [AT Protocol specification](https://atproto.com/specs/atp) as published on 25 December 2026. Each limit is the one it states:

| Type | Longest | Source |
|---|---|---|
| `Handle` | 253, labels of 63 | [Handle](https://atproto.com/specs/handle) |
| `NSID` | 317, authority 253, name 63 | [NSID](https://atproto.com/specs/nsid) |
| `TID` | exactly 13 | [TID](https://atproto.com/specs/tid) |
| `Record.Key` | 512 | [Record Key](https://atproto.com/specs/record-key) |
| `URI` | 8,192 | [AT URI](https://atproto.com/specs/at-uri-scheme) |
| `Space.Reference` | 8,192 | [Spaces](https://atproto.com/specs/space) |
| `CID` | exactly 59 | [Data Model](https://atproto.com/specs/data-model), its blessed CIDs: version 1, DRISL or raw, SHA-256, base32 |

A DID inside an identifier, a URI or a space reference is at most 2,048 long and has a method of letters only, as [DID](https://atproto.com/specs/did) states. A handle and the authority of an NSID are kept in lower case.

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
