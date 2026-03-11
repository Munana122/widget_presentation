# Widget Presentation

A comprehensive, dependency-free showcase of reusable UI widgets built with plain **HTML**, **CSS**, and **vanilla JavaScript**.

## Live Demo

Open `index.html` in any modern browser — no build step required.

## Widgets Included

| Category | Widgets |
|---|---|
| **Buttons** | Primary / Secondary / Success / Danger / Warning / Info / Outline / Ghost, sizes (SM → XL), disabled & loading states, button groups |
| **Badges & Tags** | Colour variants, pill badges, removable tags, notification count badges |
| **Forms** | Text / email / password inputs, search with prefix icon, select dropdown, textarea with character count, error & success states, checkboxes, radio buttons, toggle switches, range slider |
| **Progress & Loading** | Progress bars (animated), spinners (4 colours + large), skeleton loaders, interactive step progress |
| **Cards** | Basic, media (image), horizontal, stat cards with trend indicators |
| **Alerts** | Info / Success / Warning / Error banners (dismissible) |
| **Toast Notifications** | 4 types, auto-dismiss after 4 s, stackable |
| **Tabs** | Keyboard-navigable tabbed panels |
| **Accordion** | Collapsible FAQ-style panels |
| **Breadcrumbs** | Navigation trail |
| **Pagination** | Active-page highlight |
| **Modals / Dialogs** | Standard, confirmation (danger), form modal; Escape-to-close, backdrop click-to-close |
| **Tooltips** | Top / Right / Bottom / Left positions |
| **Dark Mode** | Full dark theme via CSS custom properties, toggled with the toggle switch in the Forms section |

## Project Structure

```
widget_presentation/
├── index.html   — markup & layout
├── styles.css   — all styles (CSS custom properties, dark mode, responsive)
├── app.js       — interactive behaviours (no dependencies)
└── README.md
```

## Features

- **Zero dependencies** — no frameworks, no bundler, no npm install needed
- **Accessible** — semantic HTML, ARIA roles/labels, keyboard navigation, visible focus states
- **Responsive** — mobile-first, works on any screen size
- **Dark mode** — toggle via the switch in the Forms section; uses CSS custom properties throughout
- **WCAG AA colour contrast** on all interactive elements

## Usage

```bash
# Just open the file — no server needed
open index.html
# or serve locally
npx serve .
```
