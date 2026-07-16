# Shopping List

A simple, native iOS to-do / shopping list app built with SwiftUI. Add items,
mark them as completed with a tap, swipe to delete, and everything is saved on the
device so your list survives app restarts.

## Features

- Add new items through a text field
- Tap an item to toggle it complete / incomplete (with strikethrough, italic, and color change)
- Swipe to delete items
- Persistent storage — items are saved locally and reloaded on launch
- Empty-state screen when the list has no items
- Keyboard dismissal on add and on tapping outside the field
- Input bar pinned to the bottom, above the safe area

## Tech & Concepts

- **SwiftUI** — declarative UI (`List`, `ForEach`, `TextField`, `Button`, `VStack`)
- **State management** — `@State` for reactive UI updates, `@FocusState` for keyboard focus
- **Data model** — a `Codable`, `Identifiable` `Item` struct
- **Persistence** — `UserDefaults` + `JSONEncoder` / `JSONDecoder` to save and load the list
- **Safe optionals** — `if let` and `try?` for safe encoding/decoding
- **Collection handling** — `firstIndex(where:)` to locate and update the correct item
- **UI/UX details** — `.safeAreaInset`, `.overlay` with `ContentUnavailableView`,
  `.contentShape` for full-row tap targets, `.onTapGesture`, `NavigationStack`

## How it works

The list of items lives in a single `@State` array. Every change (add, delete,
toggle) updates that array and immediately calls `save()`, which encodes the items
to `Data` and writes them to `UserDefaults` under a fixed key. On launch, `.onAppear`
calls `load()`, which reads that data back, decodes it, and repopulates the list.
Because the array is `@State`, any change automatically refreshes the UI.

## Requirements

- Xcode 16 or later
- iOS 18.6 or later

## Running

- Clone the repository
- Open the project in Xcode
- Select a simulator (or a connected device) and press Run

## Notes

This is a learning project — the first of a planned series of small apps built to
strengthen core SwiftUI skills before moving on to larger projects. The focus was on
understanding why each piece works, not just making it run.
