# Design System Documentation: The Kinetic Conduit

## 1. Overview & Creative North Star
This design system is built upon the Creative North Star of **"The Kinetic Conduit."** 

We are not building a static tracking tool; we are designing a high-performance engine for the human body. The aesthetic rejects the "template" look of generic fitness apps in favor of a bespoke, editorial experience that feels like a premium digital concierge. By utilizing deep charcoal foundations and high-voltage accents, we create a focused environment where the user’s data is the hero. 

To achieve this, we move away from rigid, boxed-in grids. Instead, we embrace **intentional asymmetry**, overlapping glass layers, and a high-contrast typography scale that mimics the energy of a high-end athletic training facility. The UI should feel fast, fluid, and breathing—never static.

---

## 2. Colors & Tonal Depth
Our palette is rooted in the depth of `background` (#0e0e0e), punctuated by the high-vis energy of `primary` Electric Green and `secondary` Neon Blue.

### The "No-Line" Rule
Standard UI relies on 1px borders to define sections. **In this design system, 1px solid borders are strictly prohibited for sectioning.** Boundaries must be defined through:
*   **Background Shifts:** Placing a `surface_container_low` card against a `surface` background.
*   **Vertical Space:** Using the Spacing Scale to create cognitive separation.
*   **Tonal Transitions:** Leveraging subtle color shifts to imply edge without a hard line.

### Surface Hierarchy & Nesting
Treat the UI as a physical stack of frosted materials. 
*   **Base:** `surface_dim` or `background`.
*   **Sectioning:** Use `surface_container_low` for large content areas.
*   **Interactive Cards:** Use `surface_container` or `surface_container_high` to create a "lifted" appearance.
*   **Nesting:** When placing a detail card inside a section, the inner card should use a higher tier (e.g., a `surface_container_highest` element inside a `surface_container_low` section).

### The "Glass & Gradient" Rule
To inject "visual soul," primary CTAs and hero headers should utilize gradients transitioning from `primary` (#8eff71) to `primary_container` (#2ff801). For floating navigation or modal overlays, apply **Glassmorphism**: use semi-transparent `surface_variant` colors with a `backdrop-blur` effect to allow the vibrant accent colors of the background content to bleed through.

---

## 3. Typography
The typography system is a dialogue between athletic power and clinical precision.

*   **Display & Headlines (Lexend):** This is our "Athletic" voice. Use `display-lg` for daily calorie totals or mile counts. The wide, geometric stance of Lexend conveys strength and modernism.
*   **Body & Labels (Manrope):** This is our "Data" voice. It is highly legible, modern, and neutral. It provides the necessary clarity for nutritional breakdowns and workout instructions.

**Hierarchy Strategy:** 
Use extreme scale to guide the eye. A `display-lg` metric should sit unapologetically next to a `label-sm` unit (e.g., **240** *KCAL*). This contrast eliminates the "crowded" feel of standard apps.

---

## 4. Elevation & Depth
We eschew traditional "drop shadows" in favor of **Tonal Layering**.

*   **Ambient Shadows:** If a floating effect is required (e.g., a FAB or a modal), use an ultra-diffused shadow. 
    *   *Specs:* Blur: 24px-40px | Opacity: 4%-8% | Color: Tinted with `on_surface` (#ffffff).
*   **The "Ghost Border" Fallback:** If accessibility requirements demand a container edge, use a Ghost Border. This is an `outline_variant` applied at 15% opacity. Never use 100% opaque outlines.
*   **Layering Principle:** High-priority data should always feel closer to the user. Accomplish this by moving from `surface_container_lowest` (furthest) to `surface_bright` (closest).

---

## 5. Components

### Buttons
*   **Primary:** Gradient fill (`primary` to `primary_container`) with `on_primary` text. `rounded-full` for a sporty, aerodynamic feel.
*   **Secondary:** Glass-effect background (`surface_variant` at 40% opacity) with a `primary` Ghost Border.
*   **Tertiary:** Ghost button using `title-sm` typography in `secondary` Neon Blue.

### Cards & Lists
*   **No Dividers:** Forbid the use of line dividers. Use `spacing-4` or background color stepping to separate list items.
*   **The Progress Card:** Use a `surface_container_high` background with a `primary` gradient progress bar. Ensure the "void" of the progress bar is `surface_container_lowest`.

### Inputs
*   **Text Fields:** Do not use four-sided boxes. Use a `surface_container_low` fill with a `rounded-sm` bottom-only accent in `secondary_dim`.
*   **Selection Chips:** Use `secondary_container` for the unselected state and a full `secondary` fill for the active state.

### Specialized Components: The Bio-Metric Ring
For nutrition and workout completion, use concentric rings featuring gradients of `primary` (Fitness) and `secondary` (Nutrition). These should sit on `surface_container_highest` to pop against the deep background.

---

## 6. Do's and Don'ts

### Do:
*   **Do** use intentional asymmetry. A card that is slightly wider than the one below it can create a sense of forward motion.
*   **Do** use `display-lg` for "Success" states. Make the numbers feel massive and celebratory.
*   **Do** lean into the "Dark Mode" philosophy. Ensure `on_surface` text has enough breathing room (`spacing-2.5` minimum) to prevent "glow" bleeding on OLED screens.

### Don't:
*   **Don't** use pure black (#000000) for surfaces unless it's for the `surface_container_lowest` tier. It kills the depth of the glassmorphism.
*   **Don't** use standard 1px dividers. If you feel the need for a line, use a background color shift instead.
*   **Don't** use the `error` color for anything other than critical failures. For "heavy lifting" or "high intensity," use the `primary` green—keep the vibes positive.

---
**Director's Final Note:** 
Every pixel should feel like it was placed with the precision of an Olympic athlete. If a layout feels "default," break a rule. Shift a container, blow up a headline, or deepen a gradient. Make the user feel the energy of the brand.