# My Formula Calculator - Project Documentation (PRD)

## 1. Product Overview

**My Formula Calculator** is a premium, multi-platform application designed for students, engineers, and hobbyists to create, save, and evaluate custom mathematical formulas. The app focuses on a playful yet professional "Emoji-Centric" identity, providing a highly personalized experience for managing complex calculations.

### Core Value Proposition

- **Emoji-Centric Identity**: Every formula is identified by a unique emoji, making navigation intuitive and visually engaging.
- **Offline-First Excellence**: Powered by **ObjectBox**, the app works entirely without an internet connection. Data stays on the user's device, ensuring privacy and instant performance.
- **Custom Expression Logic**: Users can define their own variables (Inputs), fixed values (Constants), and results (Outputs) using a standard math engine.

---

## 2. Requirements & User Stories

### Functional Requirements

1. **Formula Management**:
   - Create, Edit, and Delete custom mathematical formulas.
   - Define **Input Parameters** (user-provided at calculation time).
   - Define **Constants** (reusable fixed values like Pi or specific ratios).
   - Define **Output Parameters** (calculated fields using expressions).
2. **Real-time Calculation**:
   - Evaluate expressions instantly as users type values into input fields.
   - Handle complex multi-parameter equations.
3. **Organization & Discovery**:
   - Search formulas by title or description.
   - Sort by Date Created, Last Modified, or Alphabetically.
   - "Favorite" specific formulas to keep them at the top.
4. **Data Portability**:
   - Export all formulas to a JSON backup file.
   - Import formulas from a JSON backup (handling unique IDs for duplication safety).

### Non-Functional Requirements

- **Performance**: Zero-lag calculation using the `eval_ex` math engine.
- **Reliability**: Robust local persistence with ObjectBox.
- **Aesthetics**: Premium Material 3 design with "Outfit" typography and Skyblue branding.
- **Safety**: Confirmation dialogs for destructive actions (Delete).

---

## 3. Technical Architecture

### Tech Stack

- **Framework**: Flutter (Cross-platform coverage: Android, iOS, Web, Windows, macOS, Linux).
- **Local Database**: **ObjectBox** (NoSQL, High-performance).
- **State Management**: **flutter_bloc** (Strict BLoC pattern).
- **Dependency Injection**: **get_it** + **injectable**.
- **Navigation**: **go_router**.
- **Math Engine**: **eval_ex** for expression parsing and evaluation.
- **Data Models**: **freezed** + **json_serializable** for immutability and JSON support.

### Clean Architecture (Feature-First)

The project is organized by feature rather than layer, making it modular and easy to scale.

```text
lib/
├── core/
│   ├── database/    # ObjectBox store initialization
│   ├── di/          # Dependency injection setup
│   ├── math/        # Formula evaluator singleton
│   ├── router/      # Navigation configuration
│   └── theme/       # Material 3 theme definitions
├── features/
│   ├── formula/     # Shared domain entities (Formula, Calculation)
│   ├── home/        # Home screen, listing, searching & sorting
│   ├── formula_editor/ # Formula creation & drafting logic
│   └── formula_calculator/ # Interactive calculation screen
└── main.dart        # App entry point
```

---

## 4. Implementation Details

### Data Persistence (ObjectBox)

The app uses a local database for all formula data. The `ObjectBoxStore` is initialized at startup, providing a `Store` instance shared across repositories.

- **Formula Entity**: Stores title, description, emoji, timestamps, and parameters.
- **JSON Fallback**: `shared_preferences` is used for UI preferences like Sort Order or Theme Mode.

### Calculation Logic

The `FormulaEvaluator` class wraps the `eval_ex` package.

- It binds user-defined `InputParameter` and `ConstantParameter` as variables.
- It evaluates `OutputParameter` expressions.
- It handles validation to prevent crashes from malformed expressions.

---

## 5. Formal Roadmap (Timeline)

### Phase 1: Core Foundation (Completed)

- Clean Architecture scaffolding.
- Dependency Injection and Routing.
- Material 3 Design implementation with Custom Theme.

### Phase 2: Offline Persistence (Completed)

- ObjectBox implementation.
- Domain Entities (Freezed/JSON).
- Local Repositories for Formula CRUD operations.

### Phase 3: Calculation Engine (Completed)

- Integration of `eval_ex`.
- Custom Formula Evaluator logic.
- Real-time UI updates for calculated fields.

### Phase 4: Data Management (Current)

- Search, Filter, and Sorting logic.
- JSON Import/Export for data portable backups.
- Polish: Emoji Picker integration and UI feedback.

### Phase 5: Advanced Features (Planned)

- Unit Testing for complex math expressions.
- UI/UX refinements (Animations, Desktop shortcuts).
- Multi-language support (i18n).
