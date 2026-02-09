classification:
  projectType: 'Mobile App (Android Priority)'
  domain: 'Scientific Training & Bio-Metrics'
  complexity: 'Medium-High'
  projectContext: 'greenfield'
stepsCompleted: ['step-01-init', 'step-02-discovery', 'step-03-success', 'step-04-journeys', 'step-05-domain', 'step-06-innovation', 'step-07-project-type', 'step-08-scoping', 'step-09-functional', 'step-10-nonfunctional', 'step-11-polish', 'step-12-coach-ultra-integration']
inputDocuments: ['_bmad-output/brainstorming/brainstorming-session-2026-02-05.md']
documentCounts: {briefCount: 0, researchCount: 0, brainstormingCount: 1, projectDocsCount: 0}
workflowType: 'prd'
---

# PRD: Ultra-Trail Integrated Coach ("Copilot")

**Author:** Sim  
**Date:** 2026-02-09  
**Status:** Performance-Validated & Coach-Enhanced

## Executive Summary
Ultra-Trail Integrated Coach is an AI-powered "Copilot" designed to eliminate the metabolic and mechanical blind spots of ultra-marathon athletes. By synthesizing high-fidelity Garmin/Nolio data with human subjective readiness, the system provides **Algorithmic Relief**—proactive, daily training adaptations that prevent injury and optimize recovery. The project bridges the gap between rigid technical silos and the chaotic reality of an athlete's life.

## Problem Statement
Ultra-runners are masters of suffering but terrible at self-regulation. They ignore fatigue signals until injury strikes and often compensate for high mental load with "hidden" metabolic destruction (sugar cravings/stress eating), which traditional training apps completely ignore.

## Solution Overview
**Anitgravity** (working title) acts as a "Sovereign Arbiter" between the athlete's body (Biometrics), mind (Subjective Input), and plan (Nolio). It ingests raw data, filters it through a "Project Delta" algorithm, and outputs a single, actionable daily verdict: *Push, Maintain, or Bail.*

### Core Value Propositions
1.  **The Morning Verdict**: A single "Go/No-Go" status at 6:00 AM based on HRV, Sleep, and Subjective feel.
2.  **Sovereign Data Storage**: All health data lives locally on the device (SQLite/Rust), ensuring total privacy.
3.  **Psych-Metabolic Guard**: Proactive detection of "Stress-Eating" triggers via the HALT protocol.

## Functional Requirements (The "What")

### Core Biometrics & Sync
- **FR1**: Users can authenticate with Garmin/Nolio via OAuth 2.0.
- **FR2**: System retrieves biometric and activity metadata from Garmin Cloud.
- **FR3**: Users can view real-time sync status for all third-party platforms.

### Algorithms & Intelligence
- **FR4**: System calculates 14-day HRV (rMSSD) baselines.
- **FR5**: System estimates missing data gaps via a configurable 7-14 day sliding-window.
- **FR6**: Users can record Mood & Energy (1-10) sliders with offline persistence.
- **FR7**: Users can manually override estimated readiness scores.
- **FR8**: System identifies and resolves conflicts between hardware and subjective data.
- **FR9**: System generates daily "Project Delta" adaptations for Run, Strength, and Fueling.

### Governance & Output
- **FR10**: System pushes adapted training sessions to Nolio/Garmin.
- **FR11**: Users can accept/decline suggested adaptations.
- **FR12**: System monitors cumulative plan deviation over 14 days.
- **FR13**: System triggers "Coach Intervention" protocol at >20% volume loss.

### Mental Health & Nutrition (Coach Ultra Module)
- **FR14 (Panic Button)**: Users can trigger an immediate "Craving Intervention" (HALT Protocol) to log urges and receive breathing/nutrition guidance before eating.
- **FR15 (Shadow Monitor)**: System correlates high intra-day stress (Garmin Stress Score > 75) with evening sugar cravings and proactively alerts the user with nutritional defenses (e.g., "Eat Protein Now").

## Non-Functional Requirements (Quality Attributes)

| ID | Title | Requirement | Measurement |
| :--- | :--- | :--- | :--- |
| **NFR1** | **Fresh Launch** | Populated with fresh cloud data within 3s of launch. | Observational log |
| **NFR2** | **Sync Response** | End-to-end sync (Watch to App) targets < 5 minutes. | API Timestamp |
| **NFR3** | **Zero-Proactivity** | Zero automated push notifications (Except FR15 Safety Alerts). | Feature Audit |
| **NFR4** | **Encryption** | Raw biometric data is encrypted at rest on-device. | Security Audit |
| **NFR5** | **Arbiter Latency** | Offline Mood/Energy resolution at zero latency. | Local Performance |
| **NFR6** | **Battery Guard** | Pause sync if battery < 15% or signal < 20%. | OS Event Log |
| **NFR7** | **Anonymity** | AI processing uses anonymized data tokens. | Code Review |
| **NFR8** | **Psych Privacy** | "Panic Button" and HALT logs are NEVER synced to cloud; strictly local. | Network Sniffer |