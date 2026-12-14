# PR #2 Collapse Environment Review

## Summary

Diff review of [PR #2](https://github.com/elegantchaos/NavigationFlexiView/pull/2) at `d1e38a25acc7d6aa6406ab077366de3487112755` against `c48535aa0347fb42ea8342062ba21772e4cb2363`. The change gives a column the enclosing split's collapse state. The iPad and iPhone results support the new API, and the diff is ready with two small suggestions. The project has no decision log.

Skills consulted for this review are baseline git, records, refresh, review, standards, summaries and tools, and Swift concurrency, language, SwiftData, SwiftUI, SwiftUI trace, testing and validation.

## Findings

- **Suggestion. Use one collapse predicate.** The split selection, environment value, and visibility sync all evaluate the same container size class. Derive a single `isCollapsed` value in `body` and use it at all three sites so a future change to the collapse rule cannot leave the published flag out of step. [NavigationFlexiView.swift](../../Sources/NavigationFlexiView/NavigationFlexiView.swift)
- **Suggestion. Name the environment boundary in the routing example.** The README first teaches the new key and then shows a routing example that reads `horizontalSizeClass`. The enclosing browser is the right place for that read because it is outside the split. Say explicitly that the snippet belongs in the view hosting the split so a reader moving the callback into the sidebar knows to switch to the new key. [README routing example](../../README.md#routing)

## Codebase Effect

### Made Obsolete

**Keep pane-local width checks for pane layout.** In Bookish, `BrowserIndexListView` can now use the new key for both the selection getter and the nil-selection handler. Each currently reads the sidebar's size class to decide when Back clears the visible selection. The same sidebar-local check can therefore apply compact selection policy on a wide iPad. The package now supplies the appropriate signal when Bookish adopts this revision.

### Simplification Now Possible

**No simplifications recommended.**

### Duplication

**No additional duplication found.**

### Design Clarity

**No design changes recommended.** The new value comes from the enclosing split's size class. Its scope allows pane content to use it without depending on the visibility binding or on the pane's own size class.

## Validation

GitHub reported no CI checks for the reviewed revision. The package's pre-existing iPad and iPhone journal checks predate this API. [Column Visibility](../Journal/2026-12-03-column-visibility.md)

The targeted macOS library build passed. The standalone test lab built on macOS with a local package reference. A disposable copy using the identical package revision built for iOS and passed one UI smoke test on the iPhone 18 Pro Max simulator running iOS 27.3. Browse, Books, an item detail, and Capture read true, and the plain SwiftUI split read false. The iPad Pro 13-inch simulator running iPadOS 27.3 reproduced the issue at launch. All three columns were visible, the sidebar read compact and false, and the detail read regular and false.

## Not Checked

The iPad live resize cycle and two-column/three-column round trip were not exercised. Bookish was inspected at its consumption site and was not rebuilt with this revision. The lab's full validation snapshot discarded the ignored local dependency, so the iOS run used a disposable pinned checkout.
