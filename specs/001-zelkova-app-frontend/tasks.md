# Tasks: Zelkova App Frontend

**Input**: Design documents from `/specs/001-zelkova-app-frontend/`

## Phase 1: Setup

- [X] T001 Create project folder structure: `lib/`, `lib/models`, `lib/providers`, `lib/screens`, `lib/services`, `lib/widgets`
- [X] T002 Initialize Flutter project and add dependencies to `pubspec.yaml`

## Phase 2: Foundational

- [X] T003 [P] Implement data models in `lib/models/` for `User`, `CampingType`, `Booking`, `Review`
- [X] T004 [P] Set up `UserProvider` in `lib/providers/user_provider.dart` for authentication state
- [X] T005 [P] Set up `CampsiteProvider` in `lib/providers/campsite_provider.dart` for managing campsite data
- [X] T006 [P] Set up `BookingProvider` in `lib/providers/booking_provider.dart` for managing bookings
- [X] T007 Create mock API service in `lib/services/api_service.dart` to return mock data for campsites and reviews
- [X] T008 Set up basic app navigation and routing in `lib/main.dart`

## Phase 3: Main Screen & Core Navigation (Priority: P1)

**Goal**: Implement the main user interface with a bottom navigation bar for seamless navigation between Home, Explore, and Profile screens.
**Independent Test**: Launch the app and verify that the main screen loads with the bottom navigation bar, and that tapping each icon correctly switches between the respective screens.

### Tests for Core Navigation

- [X] T009 [P] [US1] Widget test for `LoadingScreen` in `test/screens/loading_screen_test.dart`
- [X] T010 [P] [US1] Widget test for `OnboardingScreen` in `test/screens/onboarding_screen_dart`
- [X] T011 [P] [US1] Widget test for `HomeScreen` in `test/screens/home_screen_test.dart`
- [x] T016 [P] [US2] Widget test for `ExploreScreen` in `test/screens/explore_screen_test.dart`
- [x] T028 [P] [US4] Widget test for `ProfileScreen` in `test/screens/profile_screen_test.dart`

### Implementation for Core Navigation

- [X] T012 [US1] Implement `MainScreen` with a bottom navigation bar in `lib/screens/main_screen.dart`
- [X] T008 Set up `MainScreen` as the entry point in `lib/main.dart`
- [x] T014 [US1] Implement `HomeScreen` UI as a tab within `MainScreen`
- [x] T015 [US1] Fetch featured campsites from the mock API service in `CampsiteProvider`
- [X] T018 [US2] Implement `ExploreScreen` UI as a tab within `MainScreen`
- [X] T020 [US2] Connect the `ExploreScreen` to the `CampsiteProvider`
- [X] T030 [US4] Implement `ProfileScreen` UI as a tab within `MainScreen`

<!--
## Phase 4: User Story 2 - Explore & Filter Camping Types (Priority: P1)

**Goal**: Allow users to explore and filter camping types from the Explore screen.
**Independent Test**: Navigate to the exploration screen and verify that camping types are displayed and can be filtered by price.

### Tests for User Story 2

- [x] T017 [P] [US2] Unit test for filtering logic in `CampsiteProvider` in `test/providers/campsite_provider_test.dart`

### Implementation for User Story 2

- [ ] T019 [US2] Implement filtering UI and logic in `ExploreScreen` and `CampsiteProvider` based on price, rating, etc.
-->

## Phase 5: User Story 3 - View Camping Details and Book (Priority: P1)

**Goal**: Allow users to view details of a camping type and book it.
**Independent Test**: Select a camping type from the Explore screen, view its details, and complete the booking process.

### Tests for User Story 3

- [x] T021 [P] [US3] Widget test for `DetailsScreen` in `test/screens/details_screen_test.dart`
- [x] T022 [P] [US3] Widget test for `BookingScreen` in `test/screens/booking_screen_test.dart`
- [x] T023 [P] [US3] Unit test for booking logic in `BookingProvider` in `test/providers/booking_provider_test.dart` (TDD)

### Implementation for User Story 3

- [x] T024 [US3] Implement `DetailsScreen` UI in `lib/screens/details_screen.dart` with Naver Map integration
- [x] T025 [US3] Implement `BookingScreen` UI in `lib/screens/booking_screen.dart` with date/person selection
- [ ] T026 [US3] Implement mock payment flow for Toss, Naver, and Kakao Pay
- [x] T027 [US3] Implement booking logic in `BookingProvider`
- [ ] T037 [US3] Display error message and alternative payment methods on payment failure [FR-017]
- [ ] T038 [US3] Display error message and suggest alternative dates on booking conflict [FR-018]
- [ ] T039 [US3] Display login/signup popup for guest users when booking [FR-016]

## Phase 6: User Story 4 - Manage Profile and Reservations (Priority: P2)

**Goal**: Allow registered users to manage their profile and view their reservations from the Profile screen.
**Independent Test**: Log in as a registered user, navigate to the profile screen, and verify reservation history.

### Tests for User Story 4

- [ ] T029 [P] [US4] Widget test for `ReservationHistoryScreen` in `test/screens/reservation_history_screen_test.dart`

### Implementation for User Story 4

- [ ] T031 [US4] Implement `ReservationHistoryScreen` UI in `lib/screens/reservation_history_screen.dart`
- [ ] T032 [US4] Implement Firebase social login flow in `UserProvider`
- [ ] T040 [US4] Implement terms agreement and permission request flow during signup [FR-012]

## Phase 7: Polish & Cross-Cutting Concerns

- [ ] T033 [P] Implement responsive UI for all screens using `MediaQuery` and `LayoutBuilder`
- [ ] T034 [P] Implement accessibility features (e.g., screen reader support) for all screens
- [ ] T035 [P] Implement offline caching for campsite data and user reviews using Hive
- [ ] T036 [P] Write unit tests for all providers to achieve >80% code coverage

## Dependencies & Execution Order

- **Phase 1 & 2**: Must be completed before any user story implementation.
- **User Stories**: Can be implemented in parallel after Phase 2 is complete.
- **Phase 7**: Can be worked on in parallel with user story implementation.
