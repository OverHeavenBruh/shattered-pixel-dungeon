# Current architecture and change boundaries

This is a concise map of the upstream project before game-specific redesign begins.

## Modules

- `SPD-classes/`: lower-level Pixel Dungeon/libGDX support code.
- `core/`: platform-independent game rules, actors, items, levels, scenes, UI, assets, and
  localization resources. Most gameplay changes will live here.
- `desktop/`: desktop launcher, packaging, and desktop-specific configuration.
- `android/`: Android application and release packaging.
- `ios/`: iOS application and packaging.
- `services/`: optional news and update service implementations.
- `docs/`: upstream setup guidance plus this project's durable design and coordination docs.

## High-conflict integration areas

The following concerns are likely to be touched by many features and therefore require a
single integration owner:

- application identity and root build configuration;
- save schema, version compatibility, and migrations;
- shared registries and central factories;
- localization files receiving text from multiple features;
- title, about, credits, supporter, news, and update scenes;
- release signing and store packaging.

Feature work should expose a small integration seam rather than editing all of these directly.

## Intended evolution

Before several large mechanics run in parallel, the project should establish:

1. final application identity and isolated save directory;
2. a minimal automated test layer around shared rules;
3. data-driven boundaries for narrative and new content where practical;
4. explicit registration points so independent features do not edit one large switch or list;
5. a documented save-migration policy.

Architecture decisions that materially change these boundaries should be recorded as a new
document under `docs/project/decisions/` before broad implementation.
