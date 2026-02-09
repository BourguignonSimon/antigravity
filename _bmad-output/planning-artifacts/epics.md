---
stepsCompleted: [1, 2, 3, 4]
inputDocuments: ['_bmad-output/planning-artifacts/prd.md', '_bmad-output/planning-artifacts/architecture.md', '_bmad-output/planning-artifacts/ux-design-specification.md']
---

# anitgravity - Epic Breakdown

## Overview

This document provides the complete epic and story breakdown for anitgravity, decomposing the requirements from the PRD, UX Design if it exists, and Architecture requirements into implementable stories.

## Requirements Inventory

### Functional Requirements

FR1: Users can authenticate with Garmin/Nolio via OAuth 2.0.
FR2: System retrieves biometric and activity metadata from Garmin Cloud.
FR3: Users can view real-time sync status for all third-party platforms.
FR4: System calculates 14-day HRV (rMSSD) baselines.
FR5: System estimates missing data gaps via a configurable 7-14 day sliding-window, implemented in the Shared Rust Core for cross-platform parity.
FR6: Users can record Mood & Energy (1-10) sliders with offline persistence.
FR7: Users can manually override estimated readiness scores.
FR8: System identifies and resolves conflicts between hardware and subjective data.
FR9: System generates daily "Project Delta" adaptations for Run, Strength, and Fueling.
FR10: System pushes adapted training sessions to Nolio/Garmin.
FR11: Users can accept/decline suggested adaptations.
FR12: System monitors cumulative plan deviation over 14 days.
FR13: System triggers "Coach Intervention" protocol at >20% volume loss.
FR14: System provides a collapsible **'Evidence Pod'** showing the biometric vs. subjective weighting used for the current Delta.
FR15: System handles Nolio API rate-limiting via an **Asynchronous Retry Queue** on the backend.
FR16: System recalibrates the 20% Intervention threshold automatically upon user goal modification.

### NonFunctional Requirements

NFR1: Populated with fresh cloud data within 3s of launch.
NFR2: End-to-end sync (Watch to App) targets < 5 minutes.
NFR3: Zero automated push notifications or reminders.
NFR4: Raw biometric data is encrypted at rest on-device.
NFR5: Offline Mood/Energy resolution at zero latency.
NFR6: Pause sync if battery < 15% or signal < 20%.
NFR7: AI processing uses anonymized data tokens.

### Additional Requirements

- **Starter Template**: `Flutter + Rust Bridge (V2)` (Mandatory for Epic 1 Story 1).
- **Backend Architecture**: Supabase (Postgres) + Rust/Python hybrid backend logic.
- **Security**: OAuth 2.0 PKCE for third-party sync, AES-256 for local biometric blobs.
- **Visual Design**: OLED-Native Dawn Patrol (Pure Black #000000, Midnight Electric #00B4D8).
- **UI Components**: Verdict Orb (CustomPainter), Sovereign Override Sliders (100ms throttle), Alpine Data Pods.
- **Accessibility**: 52x52px touch targets, 7:1 contrast ratio, high-performance haptics for verdicts.
- **Interaction Pattern**: 60s auto-timeout from Cluster-to-Zen view with scroll-reset logic.

### FR Coverage Map

FR1: Epic 1 - Authentication via Garmin/Nolio OAuth 2.0.
FR2: Epic 1 - Retreive biometric metadata from Garmin Cloud.
FR3: Epic 1 - Real-time sync status visualization.
FR4: Epic 1 - 14-day HRV (rMSSD) baseline calculation.
FR5: Epic 1 - 7-14 day sliding-window data gap estimation.
FR6: Epic 2 - Mood & Energy sliders with offline persistence.
FR7: Epic 2 - Manual readiness score overrides.
FR8: Epic 2 - Hardware vs. Subjective conflict resolution.
FR9: Epic 3 - Daily "Project Delta" training adaptations.
FR10: Epic 3 - Adapted session push to Nolio/Garmin.
FR11: Epic 3 - User Accept/Decline flow for adaptations.
FR14: Epic 3 - Collapsible 'Evidence Pod' for transparency.
FR15: Epic 3 - Nolio API rate-limiting retry queue.
FR12: Epic 4 - 14-day cumulative plan deviation monitoring.
FR13: Epic 4 - Coach Intervention protocol for volume loss.
FR16: Epic 4 - Goal-update recalibration of thresholds.

## Epic List

### Epic 1: The Biometric Foundation
Establish the core data pipeline. Includes OAuth2 authentication, Garmin biometric stream ingestion, and the 14-day HRV baseline calculation engine in Rust.
**FRs covered:** FR1, FR2, FR3, FR4, FR5.

### Epic 2: The Sovereign Hub
Implement the human-in-the-loop interaction model. Includes the 100ms Sovereign Sliders, offline-first subjective data persistence, and the Conflict Arbiter for hardware/human data resolution.
**FRs covered:** FR6, FR7, FR8.

### Epic 3: Project Delta
Deliver the "Algorithmic Relief" engine. Generates daily training adaptations, provides "Evidence Pod" transparency, and synchronizes optimized plans back to Nolio with robust rate-limit handling.
**FRs covered:** FR9, FR10, FR11, FR14, FR15.

### Epic 4: The Safety Sentinel
Implement the safety guardrail system. Monitors 14-day cumulative volume loss, triggers intervention protocols, and automatically recalibrates thresholds during goal shifts.
**FRs covered:** FR12, FR13, FR16.

<!-- Repeat for each epic in epics_list (N = 1, 2, 3...) -->

## Epic 1: The Biometric Foundation

Establish the core data pipeline. Includes OAuth2 authentication, Garmin biometric stream ingestion, and the 14-day HRV baseline calculation engine in Rust.

### Story 1.1: Project Scaffolding & Shared Brain Core

As a developer,
I want to initialize the project using the Flutter + Rust Bridge template,
So that I have a unified architectural foundation for both UI and logic.

**Acceptance Criteria:**

**Given** a new project directory
**When** I run the initialization commands for flutter-rust-template
**Then** the standard directory structure (rust/core, lib, backend) is created
**And** the project builds successfully on Android.

### Story 1.2: Garmin OAuth 2.0 PKCE Flow

As an athlete,
I want to securely connect my Garmin account via OAuth 2.0,
So that the app can access my training data.

**Acceptance Criteria:**

**Given** the app is launched and user is unauthenticated
**When** I tap "Connect Garmin"
**Then** I am redirected to the Garmin OAuth 2.0 consent page
**And** upon approval, the app receives and securely stores the access/refresh tokens.

### Story 1.3: Activity & Biometric Metadata Ingestion

As an athlete,
I want to see my recent Garmin activities and HRV/Sleep metadata synced to the app,
So that I am ready for analysis.

**Acceptance Criteria:**

**Given** a valid Garmin connection
**When** the app performs a sync
**Then** activity metadata and biometric streams (HRV, Sleep) are retrieved via API
**And** the real-time sync status is displayed in the UI.

### Story 1.4: 14-day rMSSD Baseline Engine (Rust)

As a coach,
I want to calculate a rolling 14-day HRV baseline from raw data,
So that I can accurately identify metabolic suppression.

**Acceptance Criteria:**

**Given** 14 days of ingested HRV data
**When** the baseline engine runs in the Rust core
**Then** it calculates the rolling rMSSD baseline within 5% variance of Garmin Connect
**And** the baseline is available to the UI.

### Story 1.5: 7-14 Day Sliding-Window Gap Estimation

As an athlete,
I want the system to estimate missing biometric data when I forget my watch,
So that my training loop never stalls.

**Acceptance Criteria:**

**Given** a gap in biometric data (>24 hours)
**When** the sliding-window logic is triggered
**Then** it estimates the gap based on the previous 7-14 days of data
**And** the UI clearly labels the score as "Estimated."

## Epic 2: The Sovereign Hub

Implement the human-in-the-loop interaction model. Includes the 100ms Sovereign Sliders, offline-first subjective data persistence, and the Conflict Arbiter for hardware/human data resolution.

### Story 2.1: Sovereign Mood & Energy Sliders

As an athlete,
I want to record my subjective Mood and Energy on high-contrast sliders,
So that the app understands my perceived state.

**Acceptance Criteria:**

**Given** the Morning Delta screen is active
**When** I move the Mood or Energy sliders
**Then** the Verdict Orb updates its pulse intensity within 100ms
**And** touch targets are at least 52x52px for ergonomics.

### Story 2.2: Offline Subjective Data Persistence

As an athlete,
I want my subjective inputs to save instantly even when I'm offline,
So that I don't lose my feedback in remote mountain zones.

**Acceptance Criteria:**

**Given** no network connectivity
**When** I commit my Mood and Energy scores
**Then** the data is securely stored in the local Rust-managed SQLite database
**And** the UI reflects a "Saved Locally" status.

### Story 2.3: Manual Readiness Score Override

As an expert athlete,
I want to manually override the system's estimated readiness score,
So that I can apply my own judgment to my training.

**Acceptance Criteria:**

**Given** a calculated readiness score
**When** I select the "Manual Override" action
**Then** I can input a custom readiness value
**And** this override is flagged in the data stream for future model tuning.

### Story 2.4: The "HALT" Protocol Interceptor
**As an** athlete feeling a compulsive urge,
**I want** to hit a "Panic Button" that guides me through the HALT check (Hungry, Angry, Lonely, Tired),
**So that** I can identify the real trigger before eating.

**Acceptance Criteria:**
* **Given** a long-press on the Verdict Orb (or specialized FAB),
* **When** the menu opens,
* **Then** display the 4 HALT options + "Bored".
* **And** upon selection, offer a 3-minute "Cool Down" timer (Breathing UI).
* **And** save the event locally in `psycho_metabolic_events`.

### Story 2.5: Hardware vs. Subjective Conflict Arbiter

As a coach,
I want to identify and resolve conflicts between what the watch says (HRV) and what the human feels, so that I can provide the safest training advice.

**Acceptance Criteria:**

**Given** a discrepancy between HRV biometrics and Subjective Fatigue
**When** the Arbiter logic executes
**Then** it applies the following Trust Tiers:
  - **Tier 1 (Metabolic Danger)**: If HRV is "Red," default to Pull Back regardless of feeling.
  - **Tier 2 (Subjective Veto)**: If HRV is "Green" but Fatigue is >8/10, side with the Human.
  - **Tier 3 (The Pivot)**: If both are "Yellow," suggest a Resilience Test.
**And** the divergence is logged for the "Accuracy Audit."

## Epic 3: Project Delta

Deliver the "Algorithmic Relief" engine. Generates daily training adaptations, provides "Evidence Pod" transparency, and synchronizes optimized plans back to Nolio with robust rate-limit handling.

### Story 3.1: Project Delta Adaptation Engine (Rust)

As a coach,
I want to generate daily adaptations for Run, Strength, and Fueling based on the refined readiness score,
So that I can optimize the athlete's training.

**Acceptance Criteria:**

**Given** a final readiness score (Biometric + Subjective)
**When** the adaptation engine runs in Rust
**Then** it generates specific deltas for Run (Pace/Duration), Strength (Load), and Fueling (Grams/Hour)
**And** adaptations adhere to the 80/20 polarized training principles.

### Story 3.2: Collapsible "Evidence Pod" (UI)

As an athlete,
I want to see a breakdown of why a particular adaptation was suggested,
So that I can trust the system's reasoning.

**Acceptance Criteria:**

**Given** a suggested adaptation
**When** I tap the "Info" icon on the pod
**Then** a collapsible "Evidence Pod" expands
**And** it displays the relative weighting of Biometric vs. Subjective data used in the decision.

### Story 3.3: Decision Commitment Flow (Accept/Decline)

As an athlete,
I want to explicitly accept or decline a suggested adaptation,
So that I maintain sovereignty over my training plan.

**Acceptance Criteria:**

**Given** a new Project Delta suggestion
**When** I tap "Accept"
**Then** the plan is marked for synchronization
**When** I tap "Decline"
**Then** the original plan is maintained and a reason for decline is optionally logged.

### Story 3.4: Nolio Integration & Asynchronous Retry Queue

As a developer,
I want to push adapted plans to Nolio using an asynchronous queue,
So that rate-limits don't fail the user's commitment.

**Acceptance Criteria:**

**Given** an accepted adaptation
**When** the sync service attempts to write to Nolio
**Then** it uses a background queue with an exponential backoff retry strategy
**And** the user is notified if sync remains pending after 3 attempts.

### Story 3.5: One-Tap Sync to Training Platforms

As an athlete,
I want to sync my accepted plan to both Nolio and Garmin with one tap,
So that my watch is updated for my session.

**Acceptance Criteria:**

**Given** an accepted plan
**When** I tap "Commit to Plan"
**Then** the system triggers parallel syncs to Nolio and Garmin Partner APIs
**And** the UI confirms completion with a primary success haptic.

## Epic 4: The Safety Sentinel

Implement the safety guardrail system. Monitors 14-day cumulative volume loss, triggers intervention protocols, and automatically recalibrates thresholds during goal shifts.

### Story 4.1: 14-day Cumulative Volume Tracking

As a coach,
I want to track the running 14-day deviation between the original training plan and the actual accepted deltas,
So that I can monitor long-term "Goal Erosion."

**Acceptance Criteria:**

**Given** 14 days of training history and deltas
**When** the safety service runs in the background
**Then** it calculates the cumulative volume percentage loss relative to the original plan
**And** the deviation is persistent in the Rust core.

### Story 4.2: "Coach Intervention" Protocol Trigger

As an athlete,
I want the system to warn me if my cumulative volume loss exceeds 20%,
So that I can re-evaluate my racing goals before it's too late.

**Acceptance Criteria:**

**Given** a cumulative volume loss > 20%
**When** the athlete opens the app
**Then** a "Safety Sentinel" alert is displayed prominently
**And** it suggests a "Goal Re-alignment" session.

### Story 4.3: Intervention Threshold Recalibration

As an athlete,
I want the 20% intervention threshold to recalibrate automatically if I change my goal ultra date or distant,
So that I don't get false alerts.

**Acceptance Criteria:**

**Given** a change to the user's primary goal (date or distance)
**When** the profile is saved
**Then** the safety service recalibrates the 20% threshold against the new plan baseline
**And** existing alerts are dismissed or updated.

### Story 4.4: 6 PM "Evening Reflection" Motivational Bookend

As an athlete,
I want a 6 PM prompt to reflect on my day's training,
So that I can close the emotional training loop and prep for tomorrow.

**Acceptance Criteria:**

**Given** it is 18:00 local time
**When** the app is launched or through a silent system bookend
**Then** an "Evening Reflection" card is presented
**And** the interaction is completable with a single tap to "Finalize Tomorrow."

### Story 4.5: Stress-to-Sugar Correlation Analysis (NEW)
**As a** coach,
**I want** to detect days with high physiological stress (Garmin Body Battery < 30 @ 17h),
**So that** I can push a preemptive "Nutrition Alert" advising protein intake.

**Acceptance Criteria:**
* **Given** Body Battery < 30 AND Time = 17:00 (Configurable),
* **Then** display an "Advice Card": "Battery Low. High Sugar Risk. Eat Protein now."
* **Technical note**: Logic must reside in Rust Core (Shadow Monitor) and run locally.