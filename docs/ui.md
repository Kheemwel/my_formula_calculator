# My Formula Calculator - UI & UX Documentation

## 1. Design System & Aesthetics

**My Formula Calculator** follows the **Material 3 (M3)** design principles, focusing on a vibrant, modern, and accessible interface. The visual identity is centered around a "Skyblue" branding with "Outfit" typography.

### Typography

- **Primary Font**: **Outfit** (via Google Fonts).
- **Secondary Font**: Default Material 3 font (Inter-like) as fallback.
- **Styling**: Bold weights for formula titles, semi-bold for headers, and standard weights for descriptions.

### Color Palette

- **Primary**: `0xFF00BFFF` (Deeper Skyblue).
- **Surface**:
  - **Light**: `0xFFF8FBFF` (Slight blue tint).
  - **Dark**: `0xFF0A1219`.
- **Containers**:
  - Light mode cards use white background with a faint primary border (alpha 0.1).
  - Dark mode cards use `0xFF16202A` with a faint white border (alpha 0.1).
- **Accents**: Primary color is used for active states, favorite icons, and focused borders.

### Shapes & Spacing

- **Border Radius**: `16.0px` (standardized throughout the app for cards, buttons, and text fields).
- **Padding/Margins**:
  - `AppSpacing.s`: 8.0
  - `AppSpacing.m`: 12.0
  - `AppSpacing.l`: 16.0
  - `AppSpacing.xl`: 24.0

---

## 2. Core Components

### Formula Card (`FormulaCard`)

The central UI element of the Home Screen.

- **Emoji Container**: A styled box with 8% alpha of the primary color to highlight the formula's emoji.
- **Layouts**:
  - **List Layout**: Standard vertical row for quick scanning titles and summaries.
  - **Grid Layout**: Compact view for high-density formula display, featuring a stack with favorite and menu buttons.
- **Interactions**: Tapping the card navigates directly to calculation mode.

### Input Management (`FormulaEditor`)

The UI for creating/editing formulas.

- **Parameter Inputs**: Text fields use a filled background with no border when inactive, and a 2px primary border when focused.
- **Drag-and-Drop**: (Implementation Detail) Users can reorder parameters using native Flutter `ReorderableListView`.
- **Collapsible Sections**: Expansion panels are used to collapse "Inputs" or "Constants" to avoid visual clutter during complex editing.

### Expansion Panels & Dividers

- **Collapsible Sections**: Used in the editor and calculator screens to group parameters.
- **Visual Dividers**: Used between "Favorites" and "Standard" formula groups on the Home Screen for clear separation.

---

## 3. Screen Designs

### Home Screen

- **Dynamic Header**: Displays total formula counts.
- **Search & Sort**: Integrated search bar with filtering and sorting options (A-Z, Date Created, last Modified).
- **Responsive Layout**: Automatically switches between List and Grid modes based on user preference or screen width.

### Formula Editor Screen

- **Drafting Mode**: Users can modify title, emoji, and parameters.
- **Validation**: Real-time feedback if a variable name has spaces or illegal characters.
- **Keyboard Toggle**: Provides an option to switch between the custom expression keyboard and the standard system keyboard.

### Formula Calculator Screen

- **Real-time Output Cards**: As users type into input fields, the output cards instantly calculate and display the results using `eval_ex`.
- **Interaction**: Large, accessible input fields for ease of use on mobile devices.

---

## 4. Animations & Transitions

- **Hero Transitions**: Smoothly animate the formula card/emoji during navigation from Home to Calculator.
- **State Feedback**:
  - Hover effects on Desktop/Web (card elevation increases on hover).
  - Splash effects on Card tap using `InkWell`.
  - Snackbars for success/error notifications (e.g., "Formula Saved" or "Mathematical error").
