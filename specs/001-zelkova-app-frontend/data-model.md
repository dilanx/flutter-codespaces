# Data Model: Zelkova App Frontend

## User

-   `id`: String (unique identifier)
-   `name`: String
-   `email`: String
-   `profileImageUrl`: String
-   `favorites`: List<String> (list of favorite camping type IDs)

## CampingType

-   `id`: String (unique identifier)
-   `name`: String
-   `description`: String
-   `imageUrl`: String
-   `price`: double
-   `rating`: double
-   `location`: LatLng (latitude and longitude)
-   `reviews`: List<Review>

## Booking

-   `id`: String (unique identifier)
-   `userId`: String
-   `campingTypeId`: String
-   `date`: DateTime
-   `numberOfPeople`: int
-   `options`: Map<String, dynamic>

## Review

-   `id`: String (unique identifier)
-   `userId`: String
-   `campingTypeId`: String
-   `rating`: double
-   `comment`: String
