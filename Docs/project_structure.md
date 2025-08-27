# Project Structure

## Root Directory Overview

```
nextjs-ems/
├── .next/                     # Next.js build output (auto-generated)
├── .env.local                 # Environment variables (local development)
├── .env.example              # Environment variables template
├── .eslintrc.json            # ESLint configuration
├── .gitignore                # Git ignore rules
├── .prettierrc               # Prettier configuration
├── .prettierignore           # Prettier ignore rules
├── next.config.js            # Next.js configuration
├── package.json              # Dependencies and scripts
├── tailwind.config.js        # Tailwind CSS configuration
├── tsconfig.json             # TypeScript configuration
├── postcss.config.js         # PostCSS configuration
├── README.md                 # Project documentation
├── components.json           # shadcn/ui configuration
├── app/                      # Next.js App Router directory
├── components/               # Reusable UI components
├── lib/                      # Utility functions and configurations
├── hooks/                    # Custom React hooks
├── store/                    # State management (Zustand stores)
├── types/                    # TypeScript type definitions
├── data/                     # Mock data and static files
├── public/                   # Static assets
├── styles/                   # Global styles and CSS files
└── docs/                     # Project documentation
```

## Detailed Directory Structure

### `/app` - Next.js App Router Structure

```
app/
├── layout.tsx                # Root layout component (required)
├── page.tsx                  # Homepage (Dashboard)
├── globals.css               # Global CSS imports
├── loading.tsx               # Global loading UI
├── error.tsx                 # Global error boundary
├── not-found.tsx            # 404 page
├── analysis/
│   ├── page.tsx             # Analysis page component
│   ├── loading.tsx          # Analysis loading state
│   └── error.tsx            # Analysis error boundary
├── reporting/
│   ├── page.tsx             # Reporting page component
│   ├── loading.tsx          # Reporting loading state
│   └── error.tsx            # Reporting error boundary
├── settings/
│   ├── page.tsx             # Settings page component
│   ├── loading.tsx          # Settings loading state
│   └── error.tsx            # Settings error boundary
└── api/                     # API routes (if needed for future)
    └── export/
        └── route.ts         # CSV export API route
```

### `/components` - UI Component Library

```
components/
├── ui/                      # shadcn/ui components
│   ├── avatar.tsx
│   ├── badge.tsx
│   ├── button.tsx
│   ├── calendar.tsx
│   ├── card.tsx
│   ├── dialog.tsx
│   ├── dropdown-menu.tsx
│   ├── input.tsx
│   ├── label.tsx
│   ├── popover.tsx
│   ├── select.tsx
│   ├── sheet.tsx
│   ├── table.tsx
│   ├── tabs.tsx
│   ├── toggle-group.tsx
│   └── tooltip.tsx
├── layout/                  # Layout-specific components
│   ├── sidebar.tsx          # Main navigation sidebar
│   ├── header.tsx           # Header bar with site selector
│   ├── navigation-menu.tsx  # Navigation menu items
│   └── theme-provider.tsx   # Theme context provider
├── dashboard/               # Dashboard-specific components
│   ├── time-filter.tsx      # Time range selector
│   ├── kpi-cards.tsx        # Key performance indicator cards
│   ├── consumption-chart.tsx # Main energy consumption chart
│   ├── ai-summary.tsx       # AI-generated insights
│   └── metric-card.tsx      # Individual metric display card
├── analysis/                # Analysis page components
│   ├── site-selector.tsx    # Multi-site selection component
│   ├── comparison-chart.tsx  # Site comparison visualization
│   ├── comparison-table.tsx  # Summary data table
│   └── date-range-picker.tsx # Custom date range selector
├── reporting/               # Reporting page components
│   ├── export-form.tsx      # CSV export form
│   ├── export-button.tsx    # Export trigger button
│   └── download-progress.tsx # Download progress indicator
├── settings/                # Settings page components
│   ├── settings-tabs.tsx    # Tab navigation for settings
│   ├── site-management.tsx  # Site CRUD interface
│   ├── user-management.tsx  # User management interface
│   ├── tariff-management.tsx # Tariff editing interface
│   └── confirmation-dialog.tsx # Confirmation dialogs
├── charts/                  # Chart components
│   ├── base-chart.tsx       # Base chart configuration
│   ├── line-chart.tsx       # Line chart wrapper
│   ├── bar-chart.tsx        # Bar chart wrapper
│   ├── area-chart.tsx       # Area chart wrapper
│   └── chart-tooltip.tsx    # Custom tooltip component
└── common/                  # Common/shared components
    ├── loading-spinner.tsx  # Loading states
    ├── error-boundary.tsx   # Error handling
    ├── page-header.tsx      # Page title and breadcrumbs
    ├── search-input.tsx     # Search functionality
    ├── data-table.tsx       # Reusable data table
    └── empty-state.tsx      # Empty state placeholders
```

### `/lib` - Utilities and Configurations

```
lib/
├── utils.ts                 # General utility functions (cn, etc.)
├── constants.ts             # Application constants
├── validations.ts           # Form validation schemas
├── chart-config.ts          # Chart configuration helpers
├── csv-export.ts            # CSV generation utilities
├── date-utils.ts            # Date manipulation functions
├── format-utils.ts          # Number and text formatting
├── mock-data-generator.ts   # Mock data generation
└── theme-config.ts          # Theme configuration
```

### `/hooks` - Custom React Hooks

```
hooks/
├── use-local-storage.ts     # Local storage management
├── use-theme.ts             # Theme management hook
├── use-responsive.ts        # Responsive design utilities
├── use-chart-data.ts        # Chart data processing
├── use-export.ts            # CSV export functionality
├── use-debounce.ts          # Input debouncing
├── use-outside-click.ts     # Outside click detection
└── use-keyboard-shortcuts.ts # Keyboard navigation
```

### `/store` - State Management (Zustand)

```
store/
├── index.ts                 # Store exports and configuration
├── app-store.ts             # Global application state
├── site-store.ts            # Site selection and context
├── dashboard-store.ts       # Dashboard-specific state
├── settings-store.ts        # Settings management state
├── theme-store.ts           # Theme preferences
└── types.ts                 # Store-related type definitions
```

### `/types` - TypeScript Definitions

```
types/
├── index.ts                 # Main type exports
├── api.ts                   # API response types
├── dashboard.ts             # Dashboard data types
├── site.ts                  # Site and energy data types
├── user.ts                  # User and authentication types
├── chart.ts                 # Chart configuration types
├── navigation.ts            # Navigation and routing types
└── global.d.ts              # Global type declarations
```

### `/data` - Mock Data and Static Files

```
data/
├── sites.json               # Mock site information
├── timeseries.json          # Energy consumption data
├── users.json               # Mock user data
├── tariffs.json             # Pricing information
├── summaries.json           # AI summary text content
└── chart-themes.json        # Chart color schemes
```

### `/public` - Static Assets

```
public/
├── favicon.ico              # Site favicon
├── logo.svg                 # Company logo
├── logo-dark.svg            # Dark mode logo variant
├── icons/                   # Custom icons and illustrations
│   ├── energy.svg
│   ├── dashboard.svg
│   ├── analysis.svg
│   └── settings.svg
└── images/                  # Static images
    ├── hero-bg.jpg
    └── placeholder.png
```

### `/styles` - Styling and CSS

```
styles/
├── globals.css              # Global styles and Tailwind imports
├── components.css           # Component-specific styles
├── charts.css               # Chart styling overrides
└── themes.css               # Theme variable definitions
```

## File Naming Conventions

### Component Files:

- **React Components:** `PascalCase.tsx` (e.g., `DashboardLayout.tsx`)
- **Page Components:** `page.tsx` (Next.js App Router convention)
- **Layout Components:** `layout.tsx` (Next.js App Router convention)

### Utility Files:

- **Utility Functions:** `kebab-case.ts` (e.g., `date-utils.ts`)
- **Custom Hooks:** `use-kebab-case.ts` (e.g., `use-local-storage.ts`)
- **Type Definitions:** `kebab-case.ts` (e.g., `api-types.ts`)

### Configuration Files:

- **Config Files:** `kebab-case.js/ts` (e.g., `tailwind.config.js`)
- **Environment Files:** `.env.local`, `.env.example`

## Module Organization Patterns

### Component Architecture:

```typescript
// Component structure example
export interface ComponentProps {
  // Props interface
}

const Component: React.FC<ComponentProps> = ({ ...props }) => {
  // Component logic
  return (
    // JSX
  );
};

export default Component;
```

### Store Architecture:

```typescript
// Zustand store structure
interface StoreState {
  // State properties
}

interface StoreActions {
  // Action methods
}

export const useStore = create<StoreState & StoreActions>((set, get) => ({
  // Implementation
}));
```

### Hook Architecture:

```typescript
// Custom hook structure
export const useCustomHook = (parameters) => {
  // Hook logic
  return {
    // Return values
  };
};
```

## Import/Export Conventions

### Import Organization:

```typescript
// External libraries
import React from "react";
import { NextPage } from "next";

// Internal utilities
import { cn } from "@/lib/utils";

// Components
import { Button } from "@/components/ui/button";
import { DashboardLayout } from "@/components/layout/dashboard-layout";

// Types
import type { SiteData } from "@/types/site";
```

### Path Aliases (tsconfig.json):

```json
{
  "compilerOptions": {
    "baseUrl": ".",
    "paths": {
      "@/*": ["./*"],
      "@/components/*": ["components/*"],
      "@/lib/*": ["lib/*"],
      "@/hooks/*": ["hooks/*"],
      "@/store/*": ["store/*"],
      "@/types/*": ["types/*"],
      "@/data/*": ["data/*"]
    }
  }
}
```

## Build and Deployment Structure

### Development Build:

- `.next/` - Next.js development build cache
- `node_modules/` - Package dependencies

### Production Build:

- `.next/static/` - Static assets and chunks
- `.next/server/` - Server-side rendered components
- `out/` - Static export (if using static export)

### Environment Configuration:

- `.env.local` - Local development variables
- `.env.production` - Production environment variables
- `.env.example` - Template for environment setup

This project structure promotes scalability, maintainability, and clear separation of concerns while following Next.js 14+ App Router conventions and modern React development practices.
