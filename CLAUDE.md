#always ask and crosscheck before making modifications
#only make changes to codebase, ask for approval before running commands
#all  commit and git pushes will require my manual approval

## What the App Must Do

### 1\. Show a list of notices

-   Each notice is a card with a title, time, and category (e.g., "Exams", "Classes").

-   **Unread notices must look obviously different** from read ones — but *not only by color* (so colorblind users can tell too). Read ones should fade back.

-   Filter chips at the top: **All / Unread / Exams / Classes**.

-   A **badge showing the unread count** that goes down as you read things.

### 2\. Open a notice in place

-   Tapping a card **expands it** (like an accordion) to show the full text.

-   It **immediately marks as read** — this is called **optimistic update** (you update the UI right away, before the server confirms).

-   There is **no separate detail screen**.

### 3\. "Mark all read" button

-   One tap marks everything read — also optimistically.

### 4\. Handle save failures gracefully (rollback)

-   If marking-as-read fails (e.g., no internet), the app must:

    -   **Undo the change** — the notice becomes unread again.

    -   Show a **snackbar** saying "Couldn't mark as read — RETRY".

    -   **No raw error messages** shown to the user.

-   **Prevent double taps** (so tapping twice doesn't cause weird states).

### 5\. Three list states

Every list screen needs these three states built and testable:

| State | What it shows |
| --- | --- |
| **Loading** | Grey skeleton placeholders (fake loading shapes) |
| **Empty** | Friendly message: "No notices yet" (or "You're all caught up" on the Unread filter) |
| **Error** | "Couldn't load notices" + a **Retry** button |

### 6\. Pull to refresh

-   Swipe down on the list to reload.

### 7\. Read state survives app restart

-   If you close the app and reopen it, read/unread flags must be remembered → **save to local storage**.

* * *

## Technical Requirements (the "how")

### Architecture & Stack

-   **Flutter** (latest stable) + **Dart 3**.

-   **flutter\_riverpod** with **riverpod\_annotation** code generation (for state management).

-   **go\_router** (navigation).

-   **dio** (HTTP client).

-   **freezed** (data classes).

-   **easy\_localization** (Bangla + English — no hard-coded text!).

### Folder structure

Organize by feature:

text

```
features/<name>/data, domain, presentation
```

Screens must **never import the data layer directly** — use the domain layer.

### Mock API (fake backend)

-   No real server needed. Build a **fake API class** that answers after ~5 seconds (so loading state is visible).

-   Endpoints:

    -   `GET /notices` → all notices

    -   `GET /notices?filter=unread` → only unread

    -   `POST /notices/{id}/read` → mark one read

    -   `POST /notices/read-all` → mark all read

-   Keep read flags **in memory** inside the fake API.

-   A **debug switch** makes the *next* load or save fail once — so you can demo the error state and rollback.

### Data

-   **12 notices**, in **English and Bangla** (title + body in both).

-   Fields: `id`, `category`, `title_en/bn`, `body_en/bn`, `published_at`, `is_read`.

-   Sample data provided (5 notices shown; you need 12 total).

### Design rules

-   Colors and spacing come **from the theme** — no hard-coded colors.

-   Support **light and dark mode**.

-   Suggested palette: `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`.

-   Mood: **calm, clear, scannable**.

### Bonus (optional — nice to have)

-   Category filter chips (beyond the required All/Unread).

-   Swipe to mark read/unread, with undo.

-   Attachment chip when a notice has a link.
