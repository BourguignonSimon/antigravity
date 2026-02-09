---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
inputDocuments: ['_bmad-output/planning-artifacts/prd.md', '_bmad-output/planning-artifacts/architecture.md', '_bmad-output/brainstorming/brainstorming-session-2026-02-05.md']
---

# UX Design Specification anitgravity

**Author:** Sim
**Date:** 2026-02-07

---

<!-- UX design content will be appended sequentially through collaborative workflow steps -->

## Executive Summary

### Project Vision
**Anitgravity** is a "Science-First" Ultra-Trail Copilot designed to bridge the gap between hard biometric data and human intuition. The visual vision is **"OLED-Native Dawn Patrol"**—a high-contrast, atmospheric theme optimized for 5:00 AM readability and extreme battery stewardship on the trail.

### Target Users
- **Ultra-Endurance Athletes**: Data-driven, performance-obsessed runners using Garmin and Nolio who need "At-a-Glance" verdicts on their readiness.
- **Environment**: High-glare mornings (Morning Delta) and low-light, high-fatigue race conditions (Stress Sentinel).

### Key Design Challenges
- **Battery Stewardship (NFR6)**: Every pixel counts. We will use **True Black (#000000)** for the majority of the UI to maximize OLED efficiency.
- **Glanceable Verdicts**: Turning complex HRV/Stress telemetry into simple, beautiful, and trusted "verdicts" that don't require cognitive heavy-lifting while fatigued.
- **Human-in-the-Loop**: Designing the **Expressive Toggles** so that providing subjective feedback feels like a vital coaching dialogue, not a chore.

### Design Opportunities
- **Atmospheric Immersion**: Using "Alpine Glow" soft-gradient pods against a true black void to create a premium, "Silent Partner" feeling.
- **Rust-Powered Responsiveness**: Leveraging the shared logic core to provide 100ms throttled real-time feedback on user sliders, making the "Project Delta" prediction feel alive.

## Core User Experience

### Defining Experience
The heartbeat of **Anitgravity** is the **Morning Delta Verdict**. It is the first interaction of the day that determines the athlete's training trajectory. The experience must be transformative, taking the athlete from "Data Confusion" to "Decision Clarity" in seconds.

### Platform Strategy
- **Android-First Parity**: Optimized for Android performance and battery APIs.
- **Glanceable Widget**: A 2x2 or 4x2 Home Screen Widget will serve as the "Stress Sentinel" dashboard, allowing athletes to monitor their biometrics without opening the app.
- **Offline Reliability**: The UX must remain functional during the 10-mile dead-zones common in ultra-trail running.

### Effortless Interactions
- **The Verdict Orb**: A singular, glowing UI element that communicates readiness through color, pulse-rate, and "Alpine Glow" intensity.
- **Sovereign Override**: Sliders that update the "Project Delta" prediction in real-time (100ms throttled), allowing the user to see the impact of their feelings on the science immediately.
- **Athlete Choice & Smart Defaults (Hybrid)**: The app will use "Butler Logic." It will default to the **Morning Delta** if it hasn't been seen today (Smart Navigation), but it will allow a "Primary Screen" override in settings for athletes who prefer the Dashboard or Nolio plan as their home.

### Defining Interactions
- **The Verdict Orb**: Main readiness indicator.
- **The Panic Button (Emergency Anchor)**: A subtle but accessible gesture (Double Tap on Orb or dedicated "Anchor" icon) that immediately launches the **HALT Interceptor**. This mode shifts the UI from "Data" to "Calm" (Blue/Green breathing animations).

### The HALT Interceptor Flow
1.  **Trigger**: User feels a craving -> Activates Panic Button.
2.  **Assessment**: Full-screen overlay. Question: "What do you feel?" Options: *Hungry, Angry, Lonely, Tired, Bored*.
3.  **Intervention**:
    * If *Hungry*: Show "Protein First" reminder.
    * If *Angry/Stress*: Launch "Box Breathing" (4-4-4-4) visualizer for 3 min.
4.  **Resolution**: User logs "Outcome" (Resisted / Yielded). No judgement, just data.

## Component Strategy
- **Breathing Visualizer**: A simple expanding/contracting circle using the `Midnight Blue` palette to guide respiration during HALT interventions.

## Desired Emotional Response

### Primary Emotional Goals
- **Calm Authority**: The app feels like a veteran coach—steady, certain, and calming, especially during 5:00 AM "Foggery."
- **Partnership & Agency**: Through the **Sovereign Override**, the user feels heard and empowered, not managed by an algorithm.
- **Quiet Excellence**: A premium, focused atmosphere that reflects the elite nature of ultra-trail training.

### Emotional Journey Mapping
- **The Morning (Delta)**: Shift from "Foggy Uncertainty" to **"Decision Clarity."**
- **The Day (Sentinel)**: Shift from "Ambient Worry" to **"Passive Confidence"** (knowing the app is watching for stress).
- **The Evening (Motivation)**: At 6:00 PM, a check-in triggers a shift from "Fatigued Reflection" to **"Satisfied Motivation"**—acknowledging the day's work and prepping the mind for rest or final efforts.

### Micro-Emotions
- **Trust**: Built through the accuracy of the **Project Delta** prediction after using sliders.
- **Relief**: Felt when the app suggests "Pulling Back" when the athlete was already secretly dreading a hard session.
- **Engagement**: Triggered by the 6 PM "Evening Reflection" prompt.

### Design Implications
- **Supportive Palette**: Use "Supportive Yellow" for cautions instead of alarmist red to maintain the "Calm Authority" tone.
- **Interactive Validation**: The 100ms slider feedback provides an immediate emotional payoff, reinforcing that the athlete's input matters.
- **Proactive Empathy**: The 6 PM notification should use warm, congratulatory language to enforce motivation for the evening/next day.

### Emotional Design Principles
- **Respect the Athlete**: Never use shame-based motivators. Focus on "Cumulative Growth."
- **Calm over Noise**: Fewer notifications, but higher significance.
- **Closing the Loop**: The 6 PM check-in serves as the emotional bookend to the Morning Delta.

### Desired Emotional Response
- **Relief**: The "Panic Button" acts as a psychological pressure valve.
- **No Shame**: The interface for recording a "Yield" (eating sugar) must remain neutral ("Data Recorded") to avoid the guilt-binge cycle.

## UX Pattern Analysis & Inspiration

### Inspiring Products Analysis
- **Down Dog**: Masterclass in **Tailored Simplicity**. It allows complex customization (time, focus, level) but results in a single, effortless "Start" button. We will adopt its "One-Tap Flow" once the athlete's preferences are set.
- **Garmin Connect**: Excellent for raw data integrity, but represents the **"Menu-Diving" Anti-Pattern**. We will extract the biometric trust of Garmin while abandoning its complex multi-tap navigation.

### Transferable UX Patterns
- **The "Session Builder" Pattern (from Down Dog)**: Before the Morning Delta, the user selects their "Energy" and "Mood"—this should feel as simple as choosing a yoga level in Down Dog.
- **Progressive Disclosure**: Only show complex charts when the athlete specifically taps for "More Detail." The default state is always the **Verdict Orb**.

### Anti-Patterns to Avoid
- **Setup Friction**: Forced multi-step profile setups that block the user from seeing their first Delta. We will implement "Lazy Profiles"—calculate the delta first, ask for profile details later.
- **Information Overload**: Avoid the "Dashboard of 100 Graphs." If everything is a priority, nothing is.

### Design Inspiration Strategy
- **Adopt**: The "One-Tap Execution" of Down Dog.
- **Adapt**: Garmin's biometric honesty, but wrapped in an **OLED-Native Dawn Patrol** aesthetic.
- **Avoid**: Hidden settings and deep sub-menus. If it's important for the trail, it must be within 2 taps of the home screen.

## Design System Foundation

### Design System Choice
**Custom-Themed Material 3 (Flutter)**. We will utilize the robust, accessible core of Material 3 while aggressively overriding its visual identity to match the **"Dawn Patrol"** aesthetic.

### Rationale for Selection
- **Reduced Setup Friction**: Using a proven system prevents the developer team from having to "re-invent the button," allowing focus to remain on high-stakes biometric logic.
- **Android-First Performance**: Inherent compatibility with Google's Android design standards ensuring smooth, battery-efficient transitions.
- **Custom Magic Layer**: We can easily layer `CustomPainter` elements (The Orb) over standard Material surfaces.

### Implementation Approach
- **Tokens over Pixels**: Define a strict `DawnPatrolTheme` in Flutter that enforces **Pure Black (#000000)** surfaces globally.
- **Component Pruning**: Remove all non-essential Material components (Floating Action Buttons, heavy shadows) to keep the UI lightweight and "Silent."

### Customization Strategy
- **Typography**: Shift from Default Roboto to **Outfit** or **Inter** for a more premium, technical feel.
- **Shape System**: Use 0dp corner radii for a sharp, "Science-First" look, or subtle 4dp for "Calm Authority."

## Core User Experience Mechanics

### Defining Interaction: The One-Tap Verdict
Every legendary app has a defining interaction. For **Anitgravity**, it is the transition from "Biometric Chaos" to "Actionable Clarity" via the **Verdict Orb**. This is optimized for a user in a "Foggery" state (early morning or mid-race).

### User Mental Model
Athletes currently struggle with "Menu-Diving" in apps like Garmin. The **Anitgravity** mental model is a **Partnership**: "I provide my subjective feelings, the app provides the objective math, and together we reach a 'Delta'."

### Success Criteria
- **Clarity**: Verdict understood in <500ms.
- **Speed**: <2 seconds from tap to decision.
- **Trust**: The user feels "seen" because their input immediately influences the **Project Delta** prediction.

### Experience Mechanics (The Morning Delta)
1.  **Initiation**: User taps the high-efficiency **Alpine Glow** home-screen widget.
2.  **Interaction**: Instant-on **Verdict Orb** (pumping Green/Yellow/Red). Two prominent "Down Dog" style sliders for **Mood** and **Energy**.
3.  **Feedback**: Throttled (100ms) real-time visual updates to the Orb's intensity as sliders move. Haptic "click" on commit.
4.  **Completion**: A single **"Commit to Plan"** button that bookends the interaction and triggers the **Evening Motivation** scheduled reminder.

### Novel UX Patterns
- **The Sovereign Override**: A combination of a raw biometric model and human-weighted input where the final "Delta" (the change in plan) is visible *before* commitment.
- **Alpine Pods**: Functional UI groups contained within soft glowing boundaries that separate from the "True Black" void.

## Visual Design Foundation

### Color System
We have pivoted to a **"Midnight Blue Dawn Patrol"** aesthetic. This palette is designed to feel cold, technical, and immensely high-contrast for pre-dawn readability.

- **Primary (The Orb Core)**: Midnight Electric (`#00B4D8`) - A cold, digital blue light.
- **Secondary (Atmosphere)**: Arctic Ice (`#90E0EF`) - For soft "Blue Hour" gradients inside pods.
- **Surface**: Pure Black (`#000000`) - Enforced for maximum OLED battery stewardship.
- **Success (Meadow)**: Aurora Cyan (`#00F5D4`) - A cold, glowing green/blue for "Send It" states.
- **Warning (Supportive)**: Solar Dust (`#FFEEAD`) - A muted, warm yellow for cautionary pivots.

### Typography System
- **Headlines**: **Outfit** (Geometric and technical, providing a modern "Instrument Cluster" feel).
- **Body**: **Inter** (Optimized for high-performance mobile readability across all lighting conditions).

### Spacing & Layout Foundation
- **8px Hard Grid**: A structured, compact layout that prioritizes information density over "decorative" white space.
- **Micro-Gradients**: Instead of shadows (which cost battery/pixels), we use subtle 1px border glows in **Arctic Ice** to separate components from the black void.

### Accessibility Considerations
- **High-Contrast Veracity**: All informational text must maintain a minimum 7:1 contrast ratio against the black background.
- **No-Color Fallback**: All "Verdicts" (Green/Yellow/Red) must be accompanied by a distinct pulse pattern or icon (The Orb's "Breath") for colorblind athletes.

## User Journey Flows

### Journey 1: The Morning Delta (The 5 AM "Foggery" Loop)
**Goal**: Move from data confusion to decision clarity in under 2 seconds.

```mermaid
graph TD
    A[Start: 5:00 AM Prompt/Widget] --> B{Morning Delta Seen?}
    B -- No --> C[Instant-On: Zen Orb View]
    C --> D[Pulsing Orb: Green/Yellow/Red]
    D --> E[User Adjusts Mood/Energy Sliders]
    E --> F[Orb Pulses Update Real-time]
    F --> G[Single Tap: Commit to Plan]
    G --> H[End: Decision Sync to Nolio/Cloud]
```

### Journey 2: The Day Audit (The Stress Sentinel Loop)
**Goal**: Understand "Why" I feel stressed while at work or training.

```mermaid
graph TD
    A[Start: Mid-day Tension] --> B[Open App: Instrument Cluster Dashboard]
    B --> C[View Orb + Satellite Pods]
    C --> D[Tap Stress Pod for Detail]
    D --> E[See HRV/Stress Trend Overlays]
    E --> F[Actionable Tip: Breathwork or Pivot]
    F --> G[End: Return to Dashboard]
```

### Journey 3: The Evening Reflection (The 6 PM Bookend)
**Goal**: Acknowledge the day's effort and finalize tomorrow.

```mermaid
graph TD
    A[Start: 6:00 PM Motivation Prompt] --> B[Open Reflection Screen]
    B --> C[Review Day's Delta vs. Actual Performance]
    C --> D[User Provides Subjective Feedback]
    D --> E[App Provides Motivational Feedback]
    E --> F[Finalize Tomorrow's Delta Baseline]
    F --> G[End: Peace of Mind]
```

### Journey Patterns
- **The "One-Tap" Response**: All critical daily loops must be completable with a single primary action button.
- **Contextual On-Ramps**: Transitions between Zen (Morning) and Cluster (Day) views are handled automatically based on time-of-day or specific user triggers.
- **Sovereign Validation**: Every journey involving a plan change requires the athlete's subjective slider input to be factored into the final delta.

### Flow Optimization Principles
- **Minimize Taps to Value**: No more than 2 taps from any screen to reach the primary verdict.
- **Cognitive Conservation**: Use color and haptics to communicate status before the user has to read text.
- **Graceful Offline Buffering**: If a sync fails during a journey, the UX persists the change locally and confirms with "Saved Locally (Sync Pending)."

## Component Strategy

### Design System Components
We leverage **Material 3** for all "Plumbing" components to ensure reliability and accessibility:
- **Navigation Bar**: Bottom-docked for ergonomics.
- **Lists and Scrollables**: Optimized for high-frequency data.
- **Input Fields**: Standard Material text-entry for settings.
- **Buttons**: Outlined and Tonal variants used for secondary actions.

### Custom "Magic" Components
These are the core differentiators that define the **Anitgravity** experience:
- **The Verdict Orb**: A high-fidelity, pulsing radial gradient that communicates the "C-Level" health verdict.
- **Sovereign Override Sliders**: Ergonomic, throttled (100ms) input sliders with "Alpine Glow" thumb indicators.
- **Alpine Data Pods**: Semantic containers with 1px border glows and "Arctic Ice" internal gradients.

### Component Implementation Strategy
- **Flutter CustomPainter**: Used for the Orb and Sliders to ensure "Zero-GPU" lag and high-frame-rate animations.
- **Token-Driven Styling**: All custom components pull from the `MidnightBluePalette` to ensure consistency as the app grows.

### Implementation Roadmap
- **Phase 1 (Core)**: The Orb, Sliders, and Hybrid Scaffolding (Morning Delta Focus).
- **Phase 2 (Content)**: The Data Pods, Dashboard, and Nolio sync views.
- **Phase 3 (Polish)**: Haptics, "Evening Motivation" warm-ui prompts, and animation smoothing.

## UX Consistency Patterns

### Feedback Patterns (The "Silent Partner")
- **Success**: A soft "Aurora Cyan" pulse on the Orb and a double haptic click. No "Success!" pop-ups (Calm over Noise).
- **Caution**: The Orb shifts to "Solar Dust" yellow. A single, longer vibration.
- **Error**: A persistent "Midnight Electric" dim state with a "Retry?" icon. We avoid red unless it's a data-loss emergency.

### Button Hierarchy
- **Primary ("Commit")**: Large, high-contrast **Midnight Electric** background. Always at the bottom center (thumb-optimized).
- **Secondary ("Detail")**: Outlined buttons with 1px **Arctic Ice** borders.
- **Tertiary ("Settings/Back")**: Ghost buttons (text-only) with low opacity to keep focus on the Orb.

### Navigation Patterns (Zen-to-Cluster)
- **Manual Transition**: Triggered by an **"Up-Swipe"** on the Orb or tapping the Orb to "Explode" the satellite pods.
- **Automatic Timeout (Consensus)**: The app returns to the Zen Orb state after **60 seconds** of inactivity.
- **Interaction Rules**:
    - **Scroll Reset**: Any scroll or tap in the Cluster view resets the 60s timer.
    - **Sync Governance**: The timeout countdown only begins *after* a successful biometric sync or "Commit" haptic confirmation.
- **Visual Transition**: A 300ms "Arctic Ice" fade-and-zoom transition between states.

### Loading & Empty States
- **Syncing**: The Orb enters a slow, rotating "Breath" animation using the **Arctic Ice** gradient.
- **No Data**: A "Dormant" Orb state (dark grey with a blue outline) with a single tap to "Request Garmin Sync."

## Responsive Design & Accessibility

### Responsive Strategy
- **Mobile-First**: Primary engagement via the mobile app, optimized for single-hand, high-vibration use. The Verdict Orb remains center-focused for ergonomics.
- **Glanceable Companion**: Design of the **Alpine Glow Widget** for simplified, low-power status checks without full app engagement.
- **Deep Audit (Tablet/Desktop)**: High-density multi-column layouts for pre-race data analysis and post-workout technical audits.

### Breakpoint Strategy
- **Compact (Mobile)**: <600dp. Single-column, thumb-driven navigation.
- **Medium (Tablet)**: 600dp - 840dp. Two-column layout with persistent navigation drawer.
- **Expanded (Desktop)**: >840dp. Multi-panel "Instrument Cluster" view with satellite data pods fully visible.

### Accessibility Strategy (Rugged Reliability)
- **Extreme Contrast**: Enforced **7:1 ratio** (Aurora Cyan on Pure Black) for readability in direct sunlight.
- **Fatigue Targets**: Interative elements have a minimum size of **52x52px** to account for cold, shaky, or gloved hands.
- **Pulse Grammar**: Motion-based status communication (The Orb's Breath) replaces reliance on sound or color only.

### Testing Strategy
- **Real-World Stress**: Validating high-contrast readability in varying outdoor lighting.
- **One-Handed Usability**: Verified ergonomic reach for critical verdicts.
- **Dynamic Type Support**: Ensuring layout integrity when font sizes are significantly increased for visibility.

### Implementation Guidelines
- **Density Control**: Developers must ensure that 'Cluster' views do not degrade performance on older biometric-streaming hardware.
- **Haptic Governance**: Only critical verdicts and commit-actions trigger motors to preserve battery life.

## Design Direction Decision

### Design Directions Explored
We explored two distinct visual polarities:
- **Zen Summit**: A minimalist, Orb-centric interface for low-cognitive-load interactions.
- **Instrument Cluster**: A data-dense, multi-panel interface for technical analysis.

### Chosen Direction: The Hybrid Approach
We will utilize a **Context-Aware Layout** strategy:
- **Morning Delta**: Follows the **Zen Summit** direction—minimal interference, maximal focus on the Verdict Orb.
- **Main Dashboard**: Follows the **Instrument Cluster** direction—high-density data pods providing the "Why" behind the biometrics.

### Design Rationale
This hybrid model respects the athlete's mental state. In the "Foggery" of the morning, they need an answer (Zen). During the day or post-workout, they need the technical evidence (Instrument Cluster). This aligns perfectly with the **"Dawn Patrol"** emotional goals of Calm Authority and Trust.

### Implementation Approach
- **Dynamic Scaffolding**: Flutter views will toggle between "Standard" (Orb only) and "Expanded" (Orb + Pods) configurations based on the user's navigational context and current feature (Delta vs. Dashboard).
- **Alpine Pod Reuse**: The same data pods used in the Instrument Cluster will be accessible via "Progressive Disclosure" (Tapping the Orb) even in the Zen view.

### Critical Success Moments
- **The "Pre-emptive Warning"**: When the coach detects a stress spike or HRV drop *before* the athlete feels it, creating a moment of proactive trust.
- **The "Post-Race Reflection"**: When the athlete uses the Sliders to tell the coach "It was a hard race," and the coach immediately adapts the next 3 days of recovery.

### Experience Principles
- **Choice-First Logic**: Default to the best guess, but always let the athlete choose their navigation "On-Ramp."
- **Glanceable Verdicts**: No reading required; the visual state of the "Orb" provides the verdict in under 500ms.
- **Battery-Agnostic Beauty**: Visuals must look premium but cost zero battery through True Black optimization.
