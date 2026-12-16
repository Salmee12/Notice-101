# Notice 101

A small school notice board on a single screen. Unread notices stand out, tapping one opens it in place and marks it read at once, and a failed save rolls back with a Retry. English and Bangla, light and dark mode.

There is no real server: a mock API inside the app answers from a local JSON file.

## How to run

Built with Flutter 3.38.3 and Dart 3.10.1.

```
flutter pub get
flutter run
```

The generated files (`*.g.dart`, `*.freezed.dart`) are committed. After changing a provider or a freezed class, rebuild them:

```
dart run build_runner build --delete-conflicting-outputs
```

Checks:

```
dart format lib test
flutter analyze
flutter test
```

## How to see each state

| State | How to trigger it |
| --- | --- |
| Loading | Start the app. Every load takes 5 seconds. |
| Error | Turn on airplane mode and start the app, then reconnect and tap **Retry**. Or, in a debug build, open the ⋮ menu, tap **Fail next load** and pull to refresh. |
| Empty | In the `GET /notices` handler in `lib/core/network/mock_adapter.dart`, comment out the two-line `for (final n in notices)` entry and restart. |
| All caught up | Tap **Mark all read**, then the **Unread** chip. |
| Save failed | In a debug build, open the ⋮ menu, tap **Fail next save**, then open an unread notice. Or turn on airplane mode after the list has loaded. |

The ⋮ menu also switches between English and Bangla.

## What is included

- List with All / Unread / Exams / Classes chips, an unread badge and pull to refresh
- Open in place, mark as read and **Mark all read**, all optimistic with rollback and Retry
- Read state that survives a restart
- Skeleton, empty, "all caught up" and error states
- Bonus: category chips, swipe left to mark read or unread with undo, and an attachment chip on notices with a link

## Project structure

```
lib/
  core/                  theme, router, mock API, errors, shared widgets
  features/notices/
    domain/              Notice, and the NoticesRepository contract
    data/                DTOs, remote and local sources, repository
    presentation/        viewmodels, providers, screen and widgets
```

A tap travels: widget → `NoticesViewModel` → `NoticesRepository` (contract) → `NoticesRepositoryImpl` → mock API, then local storage.

## Key decisions

**Screens never import the data layer.** Screens and widgets only use view models, providers and domain classes. The one link is in `NoticesViewModel`, which imports the provider that supplies the repository; that provider is typed as the domain contract.

**No use-case classes.** Each would only have passed a call on to the repository.

**The mock API is a Dio adapter.** The app makes normal Dio requests, so moving to a real backend means a new adapter and base URL.

**Loads take 5 seconds, saves half a second.** The brief mentions both times. The long load keeps the skeleton visible, and the short save makes a rollback quick to see.

**Filtering happens in the app.** The mock API supports `?filter=unread`, but the app filters the list it already has. Chips respond instantly, and an optimistic change shows under every filter at once.

**Saving order is server first, then device.** If the server call fails, nothing is stored, so a rollback always matches what is saved.

**Rollback only undoes its own change.** It works on the latest state, not on a copy from before the save, so other changes made meanwhile are kept. A second tap on the same notice is ignored while its save is running.

**Both read and unread choices are stored.** Some notices start out read, so storing only read IDs would lose "mark unread" after a restart.

**One extra endpoint.** Swipe to unread needs `POST /notices/{id}/unread`, which is not in the brief.

**An opened notice stays visible under Unread.** Otherwise it would vanish the moment it is tapped. It leaves the list when it is closed or the chip changes.

**Unread never depends on colour alone.** Unread notices have a bold title, a dot and the word "New".

**A darker brand colour for text.** `#0891B2` on white has a contrast of 3.7:1, below the 4.5:1 accessibility minimum. Text and buttons use `#0E7490` (5.4:1), and the original colour is kept for icons.

**Riverpod is pinned to 3.0.3.** Newer generator versions need a newer analyzer than this Flutter version allows.

## What I cut

- **Opening attachments.** The chip only shows that a notice has a link. The links are made up, so a package to open them was not worth adding.
- **An in-app theme switch.** The app follows the phone's light or dark setting.
- **Offline reading.** Only read flags are stored, so the list needs a connection to load.

## Known limits

- If pull to refresh fails, the error view replaces the list until Retry.
- If you swipe a notice to unread, tap **Mark all read** within half a second, and both saves fail, that notice shows as unread until the next refresh.
- iOS is set up but has not been built or tested.

## With more time


- Open attachments
- Enable firebase push notifications for every new notice
- Provide warning for every pending assignments nearing deadline like Google Classroom


## Screenshots and recording

| Notices | Notice opened | Save failed |
| --- | --- | --- |
| ![Notices](screenshots/App%20screens/Notices.jpg) | ![Notice opened](screenshots/App%20screens/Notice%20opened.jpg) | ![Save failed](screenshots/App%20screens/Save%20Failed.jpg) |

| Loading | Empty | Error |
| --- | --- | --- |
| ![Loading](screenshots/App%20screens/Loading.jpg) | ![Empty](screenshots/App%20screens/Empty.jpg) | ![Error](screenshots/App%20screens/Error.jpg) |

[Watch the screen recording](screenshots/App%20screens/screen%20record.mp4)

## AI usage log

I built this project with Claude Code. Every prompt is listed in order in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).
