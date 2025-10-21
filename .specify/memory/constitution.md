<!--
Sync Impact Report:
- Version change: 0.0.0 → 1.0.0
- Modified principles:
  - `[PRINCIPLE_1_NAME]` → `I. Code Quality`
  - `[PRINCIPLE_2_NAME]` → `II. Comprehensive Testing`
  - `[PRINCIPLE_3_NAME]` → `III. Consistent & Accessible UX`
  - `[PRINCIPLE_4_NAME]` → `IV. High-Performance Frontend`
  - `[PRINCIPLE_5_NAME]` → `V. Strict State Management & Navigation`
- Added sections:
  - `VI. Security First`
  - `VII. Cross-Platform Consistency`
- Removed sections: None
- Templates requiring updates:
  - ✅ `.specify/templates/plan-template.md`
  - ✅ `.specify/templates/spec-template.md`
  - ✅ `.specify/templates/tasks-template.md`
- Follow-up TODOs: None
-->
# Zelkova Camping App Frontend Constitution

## Core Principles

### I. Code Quality
Readability, modularity, and robust error handling are paramount. All code must be clear, well-documented, and structured into logical, reusable modules.

### II. Comprehensive Testing
All features must have accompanying widget and unit tests, maintaining a minimum of 80% code coverage. Critical user flows, such as booking, must follow a Test-Driven Development (TDD) approach.

### III. Consistent & Accessible UX
The UI must adhere to a natural theme, with all animations completing under 300ms. The app must be accessible, supporting screen readers and high-contrast modes. A responsive design that adapts to various screen sizes and shapes using `MediaQuery` and `LayoutBuilder` is mandatory.

### IV. High-Performance Frontend
The application must be optimized for performance, with initial load times under 2 seconds and animations maintaining a consistent 60 frames per second. Offline caching must be implemented for a seamless user experience without a network connection.

### V. Strict State Management & Navigation
The `provider` package must be used for state management. Prefetching data for upcoming screens is required to ensure seamless navigation.

### VI. Security First
All authentication tokens and sensitive user data must be handled securely, following industry best practices for storage and transmission.

### VII. Cross-Platform Consistency
All features and UI elements must be designed and implemented to provide a consistent and high-quality experience on both iOS and Android platforms.

### VIII. ThemeData-First UI
All UI components must prioritize using the globally defined `ThemeData` (from `lib/constants/app_theme.dart`) for colors, fonts, and styles to ensure consistency and maintainability. Direct styling within widgets should be avoided unless absolutely necessary.

## Governance

These principles must guide all technical decisions and architectural choices. All new features and changes must be validated against relevant user journeys to ensure they align with the product goals. Amendments to this constitution require a documented proposal and team approval.

**Version**: 1.0.0 | **Ratified**: 2025-10-18 | **Last Amended**: 2025-10-18