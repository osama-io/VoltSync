export const APP_CONFIG = {
  name: process.env.NEXT_PUBLIC_APP_NAME || "Energy Monitoring System",
  version: process.env.NEXT_PUBLIC_APP_VERSION || "0.1.0",
  company: process.env.NEXT_PUBLIC_COMPANY_NAME || "EMS Corp",
} as const;

export const ROUTES = {
  dashboard: "/",
  analysis: "/analysis",
  reporting: "/reporting",
  settings: "/settings",
} as const;

export const TIME_RANGES = {
  day: "day",
  week: "week",
  month: "month",
  custom: "custom",
} as const;

export const CHART_COLORS = {
  primary: "#2563eb",
  secondary: "#dc2626",
  tertiary: "#16a34a",
  quaternary: "#ca8a04",
  quinary: "#9333ea",
} as const;

export const SITE_COLORS = {
  1: "#3b82f6",
  2: "#ef4444",
  3: "#22c55e",
  4: "#f59e0b",
  5: "#a855f7",
  6: "#06b6d4",
} as const;

export const DEFAULT_VALUES = {
  timeRange: TIME_RANGES.week,
  chartHeight: 400,
  mobileChartHeight: 300,
  currency: "PKR",
  locale: "en-PK",
} as const;

export const BREAKPOINTS = {
  sm: 640,
  md: 768,
  lg: 1024,
  xl: 1280,
  "2xl": 1536,
} as const;
