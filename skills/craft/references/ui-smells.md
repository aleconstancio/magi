# UI Smells & Anti-Slop Reference

Every visual or copy choice must pass **The Motivated Move**: does it orient the user, communicate real state, or reduce friction? If it exists only to look "modern" or announce craft, delete it.

## Root Causes to Counter

1. **Distributional convergence:** unconstrained models regress to scraped template averages (indigo/purple gradients, Inter + rounded cards, 3-column feature grids).
2. **Flamboyance bias:** over-decorating containers, borders, and copy to look "high effort" at a glance.
3. **Context leakage:** bleeding prompt instructions, internal ontology, or stack details (*"100% client-side"*, *"4 socio-technical layers"*) into end-user UI.

## Checkable Smells

| Smell | Red Flag | Fix |
|---|---|---|
| **Tactical eyebrows** | `01 // MODULE ACTIVE` stamped above normal headings | Delete; let the heading and hierarchy speak |
| **Context leakage** | UI explains backend stack, DB fields, or prompt brief | Rewrite strictly from the user's task and vocabulary |
| **Fake telemetry** | Pulsing dots, `LIVE`/`ACTIVE`/`VERIFIED` on static or default states | Reserve badges for exceptional or in-flight state changes |
| **Aurora monoculture** | Unmotivated `#6366f1`/`#8b5cf6` gradients or glowing blobs | High-contrast neutrals + one deliberate domain-grounded accent |
| **Card inception** | Wrapping everything in bordered rounded cards on rigid grids | Use whitespace, typographic scale, hairline rules, and asymmetry |
| **Emoji chrome** | `🚀`, `✨`, `💡` prefixing headings, buttons, or nav links | Ban emojis in controls; use one consistent icon set only when it adds clarity |
| **Performative copy** | *Elevate, Unleash, Supercharge, Seamless, Empower*; hints repeating button labels | Use literal, plain-spoken nouns and verbs |
| **2nd-order "tasteful AI"** | Warm cream (`#FBF9F5`) + high-contrast serif + monospace + terracotta/sage applied regardless of domain | Match visual language to the actual medium, audience, and tool density |

## Surface Checklist Before Shipping

- **Identity & chrome:** favicon renders cleanly on light and dark browser tabs (no unintended white box); OG/meta and page titles match.
- **Continuity:** cross-page rhythm, spacing scale, type hierarchy, and interactive states feel like one coherent instrument, not disconnected templates.
- **States:** real `empty`, `loading`, `error`, `:focus-visible`, hover, and `prefers-reduced-motion` states verified visually.
