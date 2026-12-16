---
name: craft
description: >-
  Use when designing, building, refactoring, or critiquing user interfaces,
  visual identity, layouts, interactive motion, or product copy to eliminate
  AI slop and enforce domain-grounded taste.
license: MIT
---

# UI Craft & Visual Taste

Treat interface design as motivated engineering, not decoration. Every pixel, motion, container, and word must orient the user, communicate real state, or reduce cognitive friction; otherwise cut it.

## Discipline

1. **Anchor in Domain & `DESIGN.md`:** read the repo's `DESIGN.md` or existing design tokens first. If none exists, state a concise domain-fit visual thesis (palette, typography, spatial rhythm, voice) before writing UI code; never impose a canned aesthetic across unrelated domains. Write a concise `DESIGN.md` (`<= 40` lines) once the visual direction is approved.
2. **Plain Information Architecture & Human Copy:** organize navigation, sections, and labels around terms a visitor understands in one second (`Experience`, `Projects`, `Settings`). Never leak internal architecture, prompt framing, invented jargon, or corporate/engineering acronyms (`B2C`, `ADR`, template headers) into copy for end users.
3. **Show, Don't Tell:** for open taste choices (logos, hero concepts, palettes, layouts, motion), never debate in prose alone; render concrete, comparable visual specimens (HTML/SVG/PNG side by side) so the user decides with their eyes.
4. **The Motivated Move (Anti-Slop):** read [ui-smells.md](./references/ui-smells.md) before building or critiquing any UI or visual document. Eliminate both first-order AI defaults (generic purple gradients, card-inception, static pulsing badges, `01 //` eyebrows, emoji chrome, *"elevate/unleash"* copy) and second-order "tasteful AI" clichés (warm cream + editorial serif + terracotta applied regardless of domain).
5. **Mandatory Visual Inspection (Hard Gate):** never deliver any UI, landing page, or visual document (HTML/PDF/one-pager) without opening and inspecting the actual rendered output across desktop, mobile, light/dark themes, and tab/favicon surfaces. Check real color chroma, contrast, hierarchy, alignment, clipping, and copy voice, ideally in an isolated context blind to author intent, and fix defects before handing off.
