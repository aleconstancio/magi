# Design DNA Example (`DESIGN.md`)

Drop a short `DESIGN.md` (`<= 40` lines) in any UI repository so [`craft`](../skills/craft/SKILL.md) anchors visual decisions to your domain instead of guessing. Delete sections that do not apply.

```markdown
# DESIGN.md

## Domain & Audience
- Product: <what it is and who uses it in 1 line>
- Tone: <e.g., quiet technical instrument, warm editorial publication, dense ops console>

## Visual Invariants
- Surfaces & ink: <exact background, surface, primary ink, and muted ink tokens>
- Single accent: <one deliberate accent color + where it is allowed>
- Typography: <display/body/mono stack + scale rules>
- Spatial rhythm: <grid/container discipline, border vs whitespace preference>
- Motion: <only motivated state transitions; always respect prefers-reduced-motion>

## Information Architecture & Voice
- Navigation categories: <plain nouns a first-time visitor parses in 1 second>
- Copy voice: <literal, concise, zero buzzwords or internal jargon>

## References & Anti-References
- Emulate: <2–3 concrete sites, tools, or publications whose restraint fits this domain>
- Reject: <explicit anti-patterns, e.g., purple gradients, nested cards, static badges, cream/serif template clichés>
```
