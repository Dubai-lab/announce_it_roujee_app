# TODO for AnnounceIT App Implementation

## 1. Project Setup
- [x] Add Hive dependencies to pubspec.yaml
- [x] Run flutter pub get
- [x] Add provider for state management to pubspec.yaml
- [x] Run flutter pub get again

## 2. Models
- [x] Create User model (lib/models/user.dart) with Hive adapters
- [x] Create Announcement model (lib/models/announcement.dart) with Hive adapters
- [x] Generate Hive adapters using build_runner

## 3. Database Layer
- [x] Create HiveService class for DB operations (init, boxes, CRUD for users and announcements)

## 4. Authentication
- [x] Implement sign up screen
- [x] Implement sign in screen
- [x] Add auth logic with password hashing (use crypto package)

## 5. Advertiser Features
- [x] Create announcement screen
- [x] Update announcement screen
- [x] View all announcements screen
- [x] Filter announcements by status
- [x] View specific announcement screen
- [x] Delete announcement functionality

## 6. Admin Features
- [x] View all announcements screen
- [x] Change announcement status
- [x] Delete announcement
- [x] List all users screen

## 7. Custom Feature
- [x] Implement one useful feature (e.g., search announcements or notifications)

## 8. UI/UX
- [x] Design navigation and routing
- [x] Ensure clean, intuitive interfaces

## 9. Testing
- [ ] Unit tests for models
- [ ] Widget tests for screens

## 10. Final Checks
- [ ] Ensure all features work
- [ ] Prepare for presentation
