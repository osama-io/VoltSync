# UI/UX Documentation

## Design System Overview

The Energy Monitoring System (EMS) MVP follows a modern, clean design approach that prioritizes data visualization, accessibility, and user experience. The design system is built on shadcn/ui components with Tailwind CSS, ensuring consistency and maintainability.

### Design Principles

1. **Clarity**: Information should be presented clearly and without ambiguity
2. **Efficiency**: Users should be able to complete tasks quickly and intuitively
3. **Accessibility**: The interface should be usable by everyone, including users with disabilities
4. **Responsiveness**: The design should work seamlessly across all device sizes
5. **Data-Driven**: Visualizations should tell a clear story about energy consumption

## Color Palette & Theming

### Light Mode Theme

```css
:root {
  /* Primary Colors */
  --primary: 222.2 47.4% 11.2%; /* Deep blue-gray */
  --primary-foreground: 210 40% 98%; /* Light text on primary */

  /* Secondary Colors */
  --secondary: 210 40% 96.1%; /* Light gray */
  --secondary-foreground: 222.2 47.4% 11.2%; /* Dark text on secondary */

  /* Background & Surface */
  --background: 0 0% 100%; /* Pure white */
  --foreground: 222.2 84% 4.9%; /* Nearly black text */
  --card: 0 0% 100%; /* White cards */
  --card-foreground: 222.2 84% 4.9%; /* Dark text on cards */

  /* Interactive Elements */
  --muted: 210 40% 96.1%; /* Muted backgrounds */
  --muted-foreground: 215.4 16.3% 46.9%; /* Muted text */
  --accent: 210 40% 96.1%; /* Accent backgrounds */
  --accent-foreground: 222.2 47.4% 11.2%; /* Accent text */

  /* Status Colors */
  --destructive: 0 84.2% 60.2%; /* Error red */
  --destructive-foreground: 210 40% 98%; /* Light text on error */
  --warning: 38 92% 50%; /* Warning amber */
  --success: 142 71% 45%; /* Success green */

  /* Borders & Input */
  --border: 214.3 31.8% 91.4%; /* Light borders */
  --input: 214.3 31.8% 91.4%; /* Input borders */
  --ring: 222.2 84% 4.9%; /* Focus rings */
}
```

### Dark Mode Theme

```css
[data-theme="dark"] {
  /* Primary Colors */
  --primary: 210 40% 98%; /* Light blue-gray */
  --primary-foreground: 222.2 47.4% 11.2%; /* Dark text on primary */

  /* Background & Surface */
  --background: 222.2 84% 4.9%; /* Dark background */
  --foreground: 210 40% 98%; /* Light text */
  --card: 222.2 84% 4.9%; /* Dark cards */
  --card-foreground: 210 40% 98%; /* Light text on cards */

  /* Interactive Elements */
  --muted: 217.2 32.6% 17.5%; /* Dark muted */
  --muted-foreground: 215 20.2% 65.1%; /* Muted text */
  --accent: 217.2 32.6% 17.5%; /* Dark accent */
  --accent-foreground: 210 40% 98%; /* Light accent text */

  /* Borders & Input */
  --border: 217.2 32.6% 17.5%; /* Dark borders */
  --input: 217.2 32.6% 17.5%; /* Dark input borders */
  --ring: 212.7 26.8% 83.9%; /* Light focus rings */
}
```

### Chart Color Palette

```css
/* Energy Chart Colors */
--chart-primary: #2563eb; /* Blue - Main consumption */
--chart-secondary: #dc2626; /* Red - High usage alerts */
--chart-tertiary: #16a34a; /* Green - Efficient usage */
--chart-quaternary: #ca8a04; /* Yellow - Medium usage */
--chart-quinary: #9333ea; /* Purple - Peak demand */

/* Multi-site Comparison Colors */
--site-1: #3b82f6; /* Blue */
--site-2: #ef4444; /* Red */
--site-3: #22c55e; /* Green */
--site-4: #f59e0b; /* Amber */
--site-5: #a855f7; /* Purple */
--site-6: #06b6d4; /* Cyan */
```

## Typography System

### Font Families

```css
/* Primary Font */
--font-sans: "Inter", -apple-system, BlinkMacSystemFont, "Segoe UI", "Roboto", sans-serif;

/* Monospace Font (for data display) */
--font-mono: "JetBrains Mono", "Fira Code", "Consolas", monospace;
```

### Type Scale

```css
/* Headings */
.text-4xl {
  /* 36px - Page titles */
  font-size: 2.25rem;
  line-height: 2.5rem;
  font-weight: 700;
}

.text-3xl {
  /* 30px - Section headers */
  font-size: 1.875rem;
  line-height: 2.25rem;
  font-weight: 600;
}

.text-2xl {
  /* 24px - Card titles */
  font-size: 1.5rem;
  line-height: 2rem;
  font-weight: 600;
}

.text-xl {
  /* 20px - Subsection headers */
  font-size: 1.25rem;
  line-height: 1.75rem;
  font-weight: 500;
}

/* Body Text */
.text-base {
  /* 16px - Default body */
  font-size: 1rem;
  line-height: 1.5rem;
  font-weight: 400;
}

.text-sm {
  /* 14px - Secondary text */
  font-size: 0.875rem;
  line-height: 1.25rem;
  font-weight: 400;
}

.text-xs {
  /* 12px - Labels and captions */
  font-size: 0.75rem;
  line-height: 1rem;
  font-weight: 400;
}
```

## Component Library Specifications

### Navigation Components

#### Sidebar Navigation

```typescript
interface SidebarProps {
  isCollapsed?: boolean;
  onCollapse?: (collapsed: boolean) => void;
}

// Specifications:
// - Width: 280px (expanded), 64px (collapsed)
// - Height: Full viewport
// - Position: Fixed left
// - Background: Card background with border
// - Icons: 20px Lucide icons
// - Text: text-sm weight-medium
// - Active state: Primary background with rounded corners
```

#### Header Bar

```typescript
interface HeaderProps {
  title: string;
  selectedSite: Site;
  onSiteChange: (site: Site) => void;
}

// Specifications:
// - Height: 64px
// - Background: Card background with bottom border
// - Title: text-xl font-semibold
// - Site selector: 240px width minimum
// - User avatar: 32px diameter
```

### Dashboard Components

#### KPI Cards

```typescript
interface KPICardProps {
  title: string;
  value: string;
  change: number;
  changeType: "increase" | "decrease";
  period: string;
  icon?: ReactNode;
}

// Specifications:
// - Card padding: 24px
// - Title: text-sm font-medium muted-foreground
// - Value: text-2xl font-bold
// - Change badge: text-xs with appropriate color
// - Icon: 16px in muted-foreground
// - Min height: 120px
```

#### Time Filter

```typescript
interface TimeFilterProps {
  selectedRange: "day" | "week" | "month" | "custom";
  customRange?: DateRange;
  onRangeChange: (range: TimeRange) => void;
}

// Specifications:
// - Toggle group: Rounded borders, primary selection
// - Custom date picker: Popover with calendar
// - Button height: 40px
// - Gap between elements: 8px
```

#### Consumption Chart

```typescript
interface ConsumptionChartProps {
  data: EnergyData[];
  timeRange: TimeRange;
  height?: number;
  showTooltip?: boolean;
}

// Specifications:
// - Default height: 400px
// - Responsive: Min height 300px on mobile
// - Margin: top: 20px, right: 30px, left: 20px, bottom: 5px
// - Grid: Stroke color uses border color
// - Tooltip: Custom styled with card background
```

### Analysis Components

#### Site Comparison Chart

```typescript
interface ComparisonChartProps {
  sites: Site[];
  data: ComparisonData[];
  dateRange: DateRange;
}

// Specifications:
// - Multiple line chart with distinct colors
// - Legend: Horizontal, bottom positioned
// - Line stroke width: 2px
// - Dot radius: 4px on hover
// - Height: 450px (responsive: 350px mobile)
```

#### Comparison Table

```typescript
interface ComparisonTableProps {
  data: SiteComparisonData[];
  sortBy?: string;
  sortOrder?: "asc" | "desc";
}

// Specifications:
// - Header: Sticky, background-muted
// - Row height: 48px
// - Hover: Background-accent
// - Sort icons: 16px chevron icons
// - Number formatting: Right-aligned with commas
```

### Form Components

#### Export Form

```typescript
interface ExportFormProps {
  onExport: (config: ExportConfig) => void;
  isLoading?: boolean;
}

// Specifications:
// - Form spacing: 24px between sections
// - Label: text-sm font-medium
// - Input height: 40px
// - Button: Primary variant, full width
// - Loading state: Spinner with text
```

## Responsive Design Requirements

### Breakpoint System

```css
/* Mobile First Approach */
/* xs: 0px - 479px (Mobile phones) */
/* sm: 480px - 767px (Large phones, small tablets) */
/* md: 768px - 1023px (Tablets) */
/* lg: 1024px - 1279px (Small laptops) */
/* xl: 1280px - 1535px (Laptops, desktops) */
/* 2xl: 1536px+ (Large desktops) */
```

### Layout Adaptations

#### Mobile (xs - sm)

- Sidebar: Hidden by default, slide-in overlay when opened
- Header: Hamburger menu, condensed site selector
- Charts: Single column, reduced height (300px)
- KPI Cards: 2x2 grid, reduced padding (16px)
- Tables: Horizontal scroll, sticky first column

#### Tablet (md)

- Sidebar: Collapsed by default (icon-only)
- Header: Full site selector visible
- Charts: Optimized for touch interaction
- KPI Cards: 2x2 or 4x1 grid depending on orientation
- Tables: Full width with responsive columns

#### Desktop (lg+)

- Sidebar: Expanded by default
- Header: Full layout with all elements
- Charts: Full featured with hover interactions
- KPI Cards: 4x1 horizontal layout
- Tables: Full featured with sorting and filtering

### Component Responsiveness

#### Dashboard Layout

```css
/* Mobile */
@media (max-width: 767px) {
  .kpi-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  .chart-container {
    height: 300px;
  }
  .sidebar {
    transform: translateX(-100%);
  }
}

/* Tablet */
@media (min-width: 768px) and (max-width: 1023px) {
  .kpi-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  .chart-container {
    height: 350px;
  }
  .sidebar {
    width: 64px;
  }
}

/* Desktop */
@media (min-width: 1024px) {
  .kpi-grid {
    grid-template-columns: repeat(4, 1fr);
  }
  .chart-container {
    height: 400px;
  }
  .sidebar {
    width: 280px;
  }
}
```

## User Experience Flow Diagrams

### Primary User Journeys

#### Dashboard Overview Flow

```
Entry Point (/)
    ↓
Load Dashboard Page
    ↓
Display Default Time Range (Week)
    ↓
Show KPI Cards + Chart + Summary
    ↓
User Interaction Options:
    ├── Change Time Filter → Update All Components
    ├── Change Site → Update Context & Data
    ├── Navigate to Analysis → Route Change
    └── View Settings → Route Change
```

#### Site Comparison Flow

```
Analysis Page (/analysis)
    ↓
Load Site Selection Interface
    ↓
User Selects 2+ Sites
    ↓
Choose Date Range
    ↓
Generate Comparison Chart
    ↓
Display Summary Table
    ↓
Export Options Available
```

#### CSV Export Flow

```
Reporting Page (/reporting)
    ↓
Select Site from Dropdown
    ↓
Choose Date Range
    ↓
Click "Generate & Download CSV"
    ↓
Show Progress Indicator
    ↓
Generate CSV Client-Side
    ↓
Trigger Download
    ↓
Show Success Message
```

### Interaction Patterns

#### Time Filter Interaction

1. User clicks time period button (Day/Week/Month)
2. Button shows active state immediately
3. Loading indicators appear on affected components
4. Data fetches and components update
5. Charts animate to new data points
6. Summary text updates with new insights

#### Site Selection Interaction

1. User clicks site selector dropdown
2. Dropdown opens with site list
3. User selects different site
4. Dropdown closes with new selection
5. Page title updates immediately
6. All data components refresh with new site data

## Accessibility Standards

### WCAG 2.1 AA Compliance

#### Color Contrast

- Text on background: Minimum 4.5:1 ratio
- Large text (18pt+): Minimum 3:1 ratio
- Interactive elements: Minimum 3:1 ratio for non-text contrast
- Charts: Patterns + colors for colorblind accessibility

#### Keyboard Navigation

- All interactive elements must be keyboard accessible
- Focus indicators: 2px solid ring with appropriate color
- Tab order: Logical left-to-right, top-to-bottom
- Skip links: "Skip to main content" for screen readers

#### Screen Reader Support

```html
<!-- Semantic HTML structure -->
<main role="main" aria-label="Dashboard">
  <section aria-labelledby="kpi-heading">
    <h2 id="kpi-heading">Key Performance Indicators</h2>
    <!-- KPI cards with proper ARIA labels -->
  </section>

  <section aria-labelledby="chart-heading">
    <h2 id="chart-heading">Energy Consumption Chart</h2>
    <!-- Chart with alternative text description -->
  </section>
</main>
```

#### Interactive Element Requirements

- Buttons: Minimum 44x44px touch target
- Form inputs: Associated labels with `htmlFor` attributes
- Error messages: `aria-describedby` associations
- Loading states: `aria-live` regions for dynamic updates
- Modals: Proper focus management and escape key handling

### Testing Requirements

- Automated testing with axe-core
- Manual keyboard navigation testing
- Screen reader testing (NVDA, JAWS, VoiceOver)
- Color blindness simulation testing
- Mobile accessibility testing

## Animation & Micro-interactions

### Transition Specifications

```css
/* Standard transitions */
.transition-standard {
  transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
}

/* Chart animations */
.chart-enter {
  animation: slideInUp 0.3s ease-out;
}

/* Loading states */
.skeleton {
  animation: pulse 2s cubic-bezier(0.4, 0, 0.6, 1) infinite;
}

/* Focus states */
.focus-ring:focus-visible {
  outline: 2px solid var(--ring);
  outline-offset: 2px;
}
```

### Interaction Feedback

- Button press: Scale down to 0.95 for 150ms
- Card hover: Subtle elevation with shadow
- Chart hover: Highlight data point with tooltip
- Loading states: Skeleton placeholders with pulse animation
- Success actions: Green checkmark with fade-in animation

This UI/UX documentation ensures a consistent, accessible, and user-friendly interface that meets modern design standards while effectively communicating energy consumption data to business stakeholders.
