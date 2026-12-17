---
name: angular-rxjs-signals
description: Use when working with Angular reactivity, RxJS streams, Signals, subscriptions or state flow.
---


# Reactivity Guidance
- Inspect installed Angular/RxJS versions and current team patterns.
- Use Signals for suitable local/reactive state when supported and consistent; use RxJS for async streams and composition where appropriate.
- Avoid duplicate sources of truth, unnecessary nested subscriptions, and unmanaged subscriptions.
- Ensure cleanup and lifecycle-safe behavior.
- Avoid prescribing a state library without concrete complexity and team rationale.
