# Design System Specification: Kinetic Noir

## 1. Overview & Creative North Star
The Creative North Star for this design system is **"The High-Velocity Nocturne."** 

We are moving away from the static, boxy layouts of traditional dashboards. This system is designed to feel like a high-end endurance machine at midnight—precise, illuminated, and perpetually in motion. By leveraging the **Kinetic Precision** framework, we emphasize intentional asymmetry and high-contrast focal points. We do not just present data; we stage it. The goal is a premium, sporty editorial feel where the "void" (pure black background) is as functional as the content itself.

---

## 2. Colors: Tonal Depth & The "No-Line" Rule
The palette is built on a foundation of absolute darkness (`#000000` / `surface-dim`), punctuated by high-energy ambers and muted architectural teals.

### The "No-Line" Rule
**Explicit Instruction:** Designers are prohibited from using 1px solid borders to section content. Layout boundaries must be defined solely through:
1.  **Background Color Shifts:** Placing a `surface-container-low` (`#1b1b1b`) card against the `surface` (`#131313`).
2.  **Negative Space:** Utilizing the `20` (4.5rem) or `24` (5.5rem) spacing tokens to create mental groupings.

### Surface Hierarchy & Nesting
Treat the UI as a physical stack of semi-polished obsidian. 
*   **Base:** `surface` (`#131313`) for the main canvas.
*   **Secondary Content:** `surface-container-low` (`#1b1b1b`) for subtle grouping.
*   **Active/Elevated Elements:** `surface-container-high` (`#2a2a2a`) for interactive cards.
*   **The "Glass & Gradient" Signature:** For main CTAs and Hero sections, use a linear gradient transitioning from `primary` (`#ffd9b1`) to `primary-container` (`#fbb662`). This adds "soul" and prevents the UI from looking flat or "template-like."

---

## 3. Typography: Editorial Authority
We utilize **Lexend** exclusively. Its hyper-legible, geometric construction scales perfectly from high-speed headers to dense technical data.

*   **Display (Large/Medium):** Used for "Hero" stats or high-impact sporty headlines. Use `display-lg` (3.5rem) with tight letter-spacing (-0.02em) to create a sense of compressed power.
*   **Headlines:** `headline-md` (1.75rem) should be used for section titles, always paired with a `primary` or `tertiary` color token to guide the eye.
*   **Body:** `body-md` (0.875rem) serves as our workhorse. Ensure a generous line-height to maintain readability against the pure black background.
*   **Labels:** `label-md` (0.75rem) in `secondary` (`#aeccd0`) is used for metadata, providing a technical, muted contrast to the vibrant primary headers.

---

## 4. Elevation & Depth: Tonal Layering
In this design system, "Elevation" is a state of light, not a shadow.

*   **The Layering Principle:** Depth is achieved by stacking surface tokens. An inner component should use a `surface-container-highest` (`#353535`) token to sit atop a `surface-container` (`#1f1f1f`) parent.
*   **Ambient Shadows:** If a floating element (like a modal) is required, use a diffused shadow with a 4% opacity, tinted with `primary` (`#ffd9b1`). This creates a "glow" rather than a "drop shadow," mimicking a light source in a dark environment.
*   **Ghost Borders:** If an edge must be defined for accessibility, use the `outline-variant` token at **15% opacity**. Never use 100% opaque lines.
*   **Glassmorphism:** For overlays or navigation bars, use `surface-container` at 70% opacity with a `20px` backdrop-blur. This allows the high-contrast accent colors to bleed through as the user scrolls, creating a sophisticated, integrated feel.

---

## 5. Components: Precision Primitives

### Buttons
*   **Primary:** A gradient fill (`primary` to `primary-container`) with `on-primary` (`#472a00`) text. Use `xl` (0.75rem) roundedness for a modern, sporty feel.
*   **Secondary:** `surface-container-highest` background with a `ghost border`. 
*   **Tertiary:** Text-only in `tertiary` (`#ffd8c6`), utilized for low-priority actions.

### Cards & Lists
*   **Forbid Divider Lines:** Separate list items using `spacing-4` (0.9rem) or a subtle shift between `surface-container-low` and `surface-container-lowest`.
*   **Interaction:** On hover, a card should shift from `surface-container` to `surface-container-high` and apply a subtle `primary_fixed` glow.

### Input Fields
*   **State:** The default state is a `surface-container-low` fill with no border. On focus, the field receives a 1px `ghost border` using the `accent` (`#FE7A2C`) color and a slight "inner glow" from the `surface-tint`.

### Data Visualization (Signature Component)
*   **The Pulse Line:** Graphs should use the `accent` color (`#FE7A2C`) with a `tertiary_container` glow. Use asymmetric grid lines (only horizontal, 5% opacity) to maintain the sporty editorial vibe.

---

## 6. Do’s and Don’ts

### Do:
*   **Use Intentional Asymmetry:** Align text to the left while placing high-impact metrics on an unconventional grid axis.
*   **Embrace the Dark:** Allow large areas of `#000000` to exist. It focuses the user’s attention on the "glowing" interactive elements.
*   **Scale Typographically:** Use the contrast between `display-lg` and `label-sm` to create a clear informational hierarchy.

### Don’t:
*   **Don't use pure white text:** Always use `on-surface` (`#e2e2e2`) or the provided `text color` (`#D6D6CD`) to prevent eye strain against the black background.
*   **Don't use "Grey" shadows:** Shadows should be non-existent or tinted with the brand's warm amber tones.
*   **Don't crowd the interface:** If a layout feels cramped, increase the spacing using the `16` (3.5rem) or `20` (4.5rem) tokens. Velocity requires room to move.

---

## 7. Spacing & Roundedness
*   **Precision Radius:** Use `md` (0.375rem) for functional elements (inputs, small buttons) and `xl` (0.75rem) for structural elements (cards, containers).
*   **Rhythmic Spacing:** Stick strictly to the spacing scale. Use `8` (1.75rem) for standard padding and `12` (2.75rem) for vertical section gaps to ensure the "Modern Sporty" breathing room.