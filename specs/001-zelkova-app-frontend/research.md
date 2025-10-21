# Research: Zelkova App Frontend

## Naver Map Integration

**Decision**: Use the `flutter_naver_map` package for Naver Map integration.

**Rationale**: This is the official and most up-to-date package for using Naver Maps in a Flutter application. It provides a rich set of features, including markers, overlays, and camera controls.

**Alternatives considered**: Using a web view to display the Naver Map. This was rejected due to performance and UX concerns.

## Payment SDK Integration

**Decision**: For the initial implementation, we will use mock payment SDKs for Toss, Naver Pay, and Kakao Pay. The integration will be designed in a way that allows for easy replacement with the real SDKs in the future.

**Rationale**: Since this is a frontend-only project with no backend, integrating with real payment SDKs is not feasible. Using mock SDKs will allow us to build and test the payment flow without requiring a backend or real API keys.

**Alternatives considered**: None, as using real payment SDKs is not an option at this stage.

## Authentication

**Decision**: Use Firebase Authentication for user sign-in, sign-up, and social logins.

**Rationale**: Firebase Authentication provides a secure and robust solution with pre-built UI components, which simplifies the development process. It also handles the complexities of password hashing and social login integration, making it a more secure and reliable option than a mock implementation. The token received from Firebase will be sent to the backend for verification.

**Alternatives considered**: Implementing a mock authentication system. This was rejected to ensure a more realistic and secure implementation.
