### **Product Requirements Document (PRD): Energy Monitoring System (EMS) MVP**

- **Version:** 1.0
- **Date:** August 26, 2025
- **Status:** Finalized

### **1\. Introduction**

#### **1.1. Purpose**

This document outlines the features, requirements, and scope for the **frontend-only** Minimum Viable Product (MVP) of the Energy Monitoring System (EMS). It is intended for the development team and stakeholders to ensure a shared understanding of the product to be built.

#### **1.2. Product Goal**

The primary goal of the EMS MVP is to provide B2B clients with a clear, dynamic, and insightful dashboard to monitor their electricity consumption, helping them understand usage patterns and identify potential cost savings.

#### **1.3. Target Audience**

The primary users are non-technical business managers, such as:

- Operations Managers at multi-site companies (e.g., banks).
- Facility Managers at large organizations (e.g., schools).
- Business Owners responsible for operational costs.

####

####

#### **1.4. Scope**

| In Scope (For this MVP)                           |     |
| :------------------------------------------------ | :-- |
| Interactive Dashboard View                        |     |
| Analysis Page for Site Comparison                 |     |
| Reporting Page for CSV Export                     |     |
| Client-Side Settings Management                   |     |
| Fully Responsive Design (Desktop, Tablet, Mobile) |     |
| Dark Mode UI Theme                                |     |

Export to Sheets

| Out of Scope (For Future Releases)                  |
| :-------------------------------------------------- |
| User Authentication (Login, Logout, Password Reset) |
| Backend API Integration and Live Data Feeds         |
| Alerts & Notifications System                       |
| Portfolio Mode for clients with \>15 sites          |
| Role-based Access Control                           |
| Billing & Invoicing Features                        |

### **2\. Technical Stack & Core Assumptions**

- **Frontend Framework:** Next.js (using the App Router).
- **UI Component Library:** **shadcn/ui**, leveraging its components for a consistent and accessible design system.
- **Key Assumption:** This is a **frontend-only build**. All data will be static and served from local mock data files (e.g., `/data/sites.json`, `/data/timeseries.json`). The application will be fully interactive to simulate the final user experience but will **not** make any live API calls to a backend.

### **3\. Global Components & Application Shell**

This describes the persistent UI elements that wrap the main page content.

#### **3.1. Sidebar Navigation**

- **Description:** A persistent vertical navigation bar on the left side of the screen. On desktop, it should be expanded by default, showing icons and text. On smaller screens, it should collapse to be icon-only or be hidden behind a hamburger menu.
- **Nav Items (using shadcn/ui `Button` with variant="ghost"):**
  - `🏠 Dashboard` (links to `/`)
  - `📊 Analysis` (links to `/analysis`)
  - `📄 Reporting` (links to `/reporting`)
  - `⚙️ Settings` (links to `/settings`)

#### **3.2. Header Bar**

- **Description:** A thin horizontal bar at the top of the content area.
- **Components:**
  - **Organization & Site Name:** A dynamic title that reads "\[Organization Name\] \- \[Selected Site Name\]".
  - **Site Selector (`Select` component):** A dropdown to switch the context between mock sites. Changing this updates a global state that all pages and components will use.
  - **User Profile (`Avatar` and `DropdownMenu` components):** A placeholder for the user's name/initials. Clicking it can show a simple "Logout" option (which would do nothing in this build).

### **4\. Detailed Feature Requirements**

#### **4.1. Page: Dashboard (`/`)**

- **User Story:** "As an Operations Manager, I want to see a comprehensive, at-a-glance overview of a site's energy performance so I can quickly assess its status and spot trends."
  - **4.1.1. Global Time Filter Bar**
    - **Description:** The master control for the dashboard view.
    - **Components:**
      - A `ToggleGroup` for "Day", "Week", "Month".
      - A `Button` with a calendar icon that opens a `Calendar` within a `Popover` for custom date range selection.
      - Two `Button` components for Previous (`<`) and Next (`>`) navigation.
    - **Acceptance Criteria:**
      - The component must manage a `dateRange` state.
      - Clicking any button must update this state.
      - All other components on the dashboard must listen and react to changes in this `dateRange` state.
  - **4.1.2. Dynamic KPI Cards (`Card` component)**
    - **Description:** A responsive grid of 4 cards displaying the most important metrics, adapting their titles and values based on the selected `dateRange`. Each card will contain a `Badge` to show the percentage change compared to the previous period.
    - **Card 1: Consumption:** Title changes from "Consumption Today" to "This Week's Consumption". Value is the sum of kWh for the period.
    - **Card 2: Cost:** Title changes from "Cost Today" to "This Week's Cost". Value is `Consumption * Tariff`.
    - **Card 3: Peak Demand:** Title changes from "Today's Peak" to "This Month's Peak". Value is the `max(kW)` for the period.
    - **Card 4: Live Power (Static):** Title is always "Live Power". Value is always the latest mock data point. This card does not react to the `dateRange` state.
  - **4.1.3. Main Consumption Graph (using Recharts)**
    - **Description:** A large, interactive `LineChart` or `BarChart` visualizing kWh consumption.
    - **Acceptance Criteria:**
      - The chart must re-render with the appropriate data series when the `dateRange` changes.
      - A `Tooltip` must appear on hover, showing the precise date/time and kWh value.
      - The chart must be fully responsive.
  - **4.1.4. Adaptive AI Summary**
    - **Description:** A styled text block that provides a human-readable summary.
    - **Acceptance Criteria:**
      - The text content must update based on the selected `dateRange`. This will be simulated by fetching different mock text strings from a JSON file based on the selected range (e.g., `summary.day`, `summary.week`).

#### **4.2. Page: Analysis (`/analysis`)**

- **User Story:** "As a Facility Manager, I want to compare the energy usage of multiple sites on a single graph to identify which ones are the most or least efficient."
  - **Components:**
    - Two or more `Select` components to choose the sites for comparison.
    - A `DatePicker` with `range` mode for selecting a custom date range.
    - A `LineChart` (Recharts) capable of rendering multiple data series.
    - A `Table` component to display a summary of totals for each compared site.
  - **Acceptance Criteria:**
    - The user must be able to select at least two different sites.
    - The chart must display a unique, colored line for each selected site's consumption data.
    - The summary table must accurately reflect the totals for each site over the chosen date range.

#### **4.3. Page: Reporting (`/reporting`)**

- **User Story:** "As a manager, I need to export the detailed energy data for a specific site and period into a CSV file so I can use it in my own reports and presentations."
  - **Components:**
    - A simple form layout.
    - A `Select` component to choose a single site.
    - A `DatePicker` with `range` mode.
    - A `Button` labeled "Generate & Download CSV".
  - **Acceptance Criteria:**
    - Upon clicking the button, a CSV file must be generated on the client-side from the mock time-series data.
    - The generated file must automatically trigger a download in the user's browser.
    - The file name should be descriptive (e.g., `export-site-name-2025-07-01-to-2025-07-31.csv`).

#### **4.4. Page: Settings (`/settings`)**

- **User Story:** "As an admin, I need a centralized place to manage my organization's sites, users, and electricity tariffs."
  - **Components:** A `Tabs` component to organize the three distinct settings areas.
  - **4.4.1. Site Management Tab**
    - A `Table` displaying all mock sites with columns for Name and Address.
    - A `Button` "Add New Site" that opens a `Dialog` or `Sheet` containing a form to add a new site. Submitting the form will add the new site to the client-side state (it will disappear on refresh).
  - **4.4.2. User Management Tab**
    - A `Table` displaying mock users with columns for Email and Role.
    - A `Button` "Invite New User" that opens a `Dialog` with a form for an email and a `Select` for a role. Submitting will simulate the invitation.
  - **4.4.3. Tariff Management Tab**
    - A list of all sites fetched from the mock data.
    - An `Input` field next to each site to display and edit its mock tariff (PKR/kWh).
    - A single "Save Changes" `Button` that simulates saving the updated tariff values to the client-side state.
