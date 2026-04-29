# Design System Strategy: The Kinetic Precision Framework

## 1. Overview & Creative North Star: "The Kinetic Precision"
This design system moves beyond the static nature of typical attendance platforms. Our Creative North Star is **"The Kinetic Precision."** It blends the high-stakes accuracy of professional sports timing with the sophisticated editorial layout of a premium fitness journal. 

We break the "template" look by eschewing rigid, boxed-in grids in favor of **Intentional Asymmetry** and **Tonal Depth**. By utilizing deep navy (`primary`) against expansive, airy neutrals (`surface`), we create a high-contrast environment that feels both authoritative and energetic. Elements should feel like they are in motion—utilizing overlapping layers and breathable white space to guide the eye toward the most critical data points.

---

## 2. Colors & Surface Architecture
The palette is rooted in a "Sport-Luxury" aesthetic: deep, reliable navies balanced by high-performance "Signal" colors.

### The "No-Line" Rule
To achieve a premium, modern feel, **1px solid borders are strictly prohibited for sectioning.** Boundaries between content areas must be defined exclusively through background color shifts or tonal transitions.
*   **Example:** A `surface-container-low` sidebar sitting directly against a `surface` dashboard. The eye perceives the edge through the shift in value, not a structural line.

### Surface Hierarchy & Nesting
Treat the UI as a series of physical layers—like stacked sheets of frosted glass. 
*   **Base:** `surface` (#f7f9fb)
*   **Mid-Ground:** `surface-container` (#eceef0) for secondary content.
*   **Fore-Ground:** `surface-container-lowest` (#ffffff) for primary interactive cards.
*   **Nesting Logic:** Place a `surface-container-lowest` card on a `surface-container-low` section to create a soft, natural lift.

### The "Glass & Gradient" Rule
Floating elements (modals, dropdowns) should utilize **Glassmorphism**. Use `surface` at 80% opacity with a `backdrop-blur` of 12px. For primary CTAs, apply a subtle linear gradient from `primary` (#001d50) to `primary_container` (#00317b) at a 135-degree angle to add "visual soul" and depth.

---

## 3. Typography: The Editorial Scale
We pair the geometric precision of **Lexend** for high-impact displays with the functional clarity of **Inter** for data-heavy environments.

*   **Display (Lexend):** Used for "Big Data" moments—total hours, athlete counts, or hero headers. It conveys the "Athletic" personality through its wide, confident stance.
*   **Headline & Title (Lexend):** Provides a clear, authoritative hierarchy.
*   **Body & Label (Inter):** Optimized for high-speed scanning of attendance tables and logs. 

**Typographic Contrast:** Always pair a `display-lg` stat with a `label-md` descriptor in `on-surface-variant` to create a sophisticated, editorial contrast between "The Number" and "The Context."

---

## 4. Elevation & Depth: Tonal Layering
We move away from the "drop shadow" defaults of the early web.

*   **Ambient Shadows:** If a shadow is required for a floating state, it must be extra-diffused. Use the `on-surface` color at 6% opacity with a 24px blur and an 8px Y-offset. This mimics natural light rather than a digital "glow."
*   **The "Ghost Border" Fallback:** If accessibility requires a container edge in high-glare environments, use the `outline-variant` token at **15% opacity**. Never use 100% opaque borders.
*   **Layered Interaction:** When a user hovers over a `surface-container-low` card, transition it to `surface-container-lowest` while slightly increasing the ambient shadow. This creates a "lift" sensation without changing the physical footprint.

---

## 5. Components

### Primary Action Buttons
*   **Style:** `primary` to `primary_container` gradient.
*   **Shape:** `xl` (0.75rem) corner radius for a modern, sporty feel.
*   **Typography:** `label-md` in all-caps with 0.05em letter spacing for an "active" look.

### Data Cards & Attendance Lists
*   **Rule:** Forbid divider lines. 
*   **Structure:** Use `spacing-6` (1.5rem) vertical padding between list items. Separate unique data groups by alternating between `surface` and `surface-container-low` backgrounds.
*   **The "Scan Streak":** For valid scans, use a 4px vertical "accent bar" of `secondary` (#006d37) on the far left of the card.

### Input Fields & Scanners
*   **State:** Default state uses `surface-container-high` as a background.
*   **Active:** On focus, the background shifts to `surface-container-lowest` with a `primary` 2px bottom-only "active track."
*   **Error:** Use `error` (#ba1a1a) text with a `error_container` subtle background fill.

### Performance Chips
*   **Success Scan:** `secondary_container` background with `on_secondary_container` text.
*   **Invalid Scan:** `error_container` background with `on_error_container` text.
*   **Visual:** Use the `full` (9999px) roundedness scale for a sleek, pill-shaped look.

---

## 6. Do’s and Don’ts

### Do
*   **Do** use asymmetrical layouts. For example, a large `display-md` metric on the left balanced by a compact `body-sm` data list on the right.
*   **Do** leverage `spacing-16` or `spacing-20` for major section breaks to let the design breathe.
*   **Do** use `lexend` for anything that needs to feel "Fast" or "Powerful."

### Don’t
*   **Don’t** use 1px borders to separate table rows; use subtle background stripes (`surface-container-low`).
*   **Don’t** use pure black for text. Always use `on-surface` (#191c1e) to maintain a premium, softened contrast.
*   **Don’t** use standard "Drop Shadows." If it looks like a default plugin, it’s wrong. Aim for soft, ambient tonal shifts.
*   **Don’t** crowd the interface. Attendance tracking is stressful; the UI should be the calm, reliable partner.