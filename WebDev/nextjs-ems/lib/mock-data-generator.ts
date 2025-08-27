import {
  addDays,
  startOfDay,
  startOfWeek,
  startOfMonth,
} from "date-fns";
import type { EnergyData, TimeRange, DateRange } from "@/types";

// Base consumption patterns for different site types
const SITE_PATTERNS = {
  "site-001": { baseLoad: 180, peakMultiplier: 1.4, variance: 0.15 }, // Office
  "site-002": { baseLoad: 320, peakMultiplier: 1.8, variance: 0.25 }, // Manufacturing
  "site-003": { baseLoad: 95, peakMultiplier: 1.2, variance: 0.1 }, // Warehouse
  "site-004": { baseLoad: 145, peakMultiplier: 1.3, variance: 0.12 }, // Regional Office
  "site-005": { baseLoad: 280, peakMultiplier: 1.1, variance: 0.08 }, // Data Center
  "site-006": { baseLoad: 120, peakMultiplier: 1.35, variance: 0.14 }, // Branch Office
} as const;

// Hourly consumption patterns (0-23 hours)
const HOURLY_PATTERNS = [
  0.3,
  0.25,
  0.22,
  0.2,
  0.18,
  0.2,
  0.4,
  0.7, // 00-07: Night/Early morning
  0.9,
  1.0,
  1.0,
  1.0,
  0.95,
  0.85,
  1.0,
  1.0, // 08-15: Business hours
  0.95,
  0.9,
  0.7,
  0.6,
  0.5,
  0.45,
  0.4,
  0.35, // 16-23: Evening/Night
];

// Weekly patterns (0=Sunday, 6=Saturday)
const WEEKLY_PATTERNS = [0.4, 1.0, 1.0, 1.0, 1.0, 1.0, 0.6];

/**
 * Generate random energy consumption data for a specific site and time range
 */
export function generateEnergyData(
  siteId: string,
  dateRange: DateRange,
  intervalHours: number = 1
): EnergyData[] {
  const pattern = SITE_PATTERNS[siteId as keyof typeof SITE_PATTERNS];
  if (!pattern) {
    throw new Error(`Unknown site ID: ${siteId}`);
  }

  const data: EnergyData[] = [];
  const current = new Date(dateRange.from);
  const end = new Date(dateRange.to);

  while (current <= end) {
    const hour = current.getHours();
    const dayOfWeek = current.getDay();

    // Calculate base consumption with patterns
    const hourlyMultiplier = HOURLY_PATTERNS[hour];
    const weeklyMultiplier = WEEKLY_PATTERNS[dayOfWeek];
    const randomVariance = 1 + (Math.random() - 0.5) * pattern.variance;

    const consumption =
      pattern.baseLoad *
      hourlyMultiplier *
      weeklyMultiplier *
      randomVariance *
      intervalHours;

    // Calculate peak demand (typically 10-20% higher than average consumption rate)
    const peakDemand = (consumption / intervalHours) * pattern.peakMultiplier;

    // Get site tariff (in real app, this would come from sites data)
    const tariff = getSiteTariff(siteId);
    const cost = consumption * tariff;

    data.push({
      timestamp: current.toISOString(),
      consumption: Math.round(consumption * 100) / 100,
      cost: Math.round(cost * 100) / 100,
      peakDemand: Math.round(peakDemand * 100) / 100,
      siteId,
    });

    current.setTime(current.getTime() + intervalHours * 60 * 60 * 1000);
  }

  return data;
}

/**
 * Get site tariff rate
 */
function getSiteTariff(siteId: string): number {
  const tariffMap = {
    "site-001": 18.5,
    "site-002": 16.25,
    "site-003": 15.75,
    "site-004": 17.8,
    "site-005": 19.9,
    "site-006": 16.8,
  };

  return tariffMap[siteId as keyof typeof tariffMap] || 18.0;
}

/**
 * Generate date range based on time range selection
 */
export function getDateRangeFromTimeRange(
  timeRange: TimeRange,
  customRange?: DateRange
): DateRange {
  const now = new Date();

  switch (timeRange) {
    case "day":
      return {
        from: startOfDay(now),
        to: now,
      };

    case "week":
      return {
        from: startOfWeek(now, { weekStartsOn: 1 }), // Start from Monday
        to: now,
      };

    case "month":
      return {
        from: startOfMonth(now),
        to: now,
      };

    case "custom":
      if (!customRange) {
        // Default to last 7 days if no custom range provided
        return {
          from: addDays(now, -7),
          to: now,
        };
      }
      return customRange;

    default:
      return {
        from: addDays(now, -7),
        to: now,
      };
  }
}

/**
 * Generate aggregated KPI metrics from energy data
 */
export function calculateKPIMetrics(
  data: EnergyData[],
  previousData: EnergyData[]
): {
  consumption: { value: number; change: number };
  cost: { value: number; change: number };
  peakDemand: { value: number; change: number };
  averagePower: { value: number; change: number };
} {
  const currentConsumption = data.reduce((sum, d) => sum + d.consumption, 0);
  const currentCost = data.reduce((sum, d) => sum + d.cost, 0);
  const currentPeakDemand = Math.max(...data.map((d) => d.peakDemand));
  const currentAveragePower =
    data.length > 0 ? currentConsumption / data.length : 0;

  const previousConsumption = previousData.reduce(
    (sum, d) => sum + d.consumption,
    0
  );
  const previousCost = previousData.reduce((sum, d) => sum + d.cost, 0);
  const previousPeakDemand = Math.max(...previousData.map((d) => d.peakDemand));
  const previousAveragePower =
    previousData.length > 0 ? previousConsumption / previousData.length : 0;

  const calculateChange = (current: number, previous: number): number => {
    if (previous === 0) return 0;
    return ((current - previous) / previous) * 100;
  };

  return {
    consumption: {
      value: currentConsumption,
      change: calculateChange(currentConsumption, previousConsumption),
    },
    cost: {
      value: currentCost,
      change: calculateChange(currentCost, previousCost),
    },
    peakDemand: {
      value: currentPeakDemand,
      change: calculateChange(currentPeakDemand, previousPeakDemand),
    },
    averagePower: {
      value: currentAveragePower,
      change: calculateChange(currentAveragePower, previousAveragePower),
    },
  };
}

/**
 * Get interval hours based on time range for appropriate data density
 */
export function getIntervalHours(timeRange: TimeRange): number {
  switch (timeRange) {
    case "day":
      return 1; // Hourly data
    case "week":
      return 4; // 4-hour intervals
    case "month":
      return 24; // Daily data
    case "custom":
      return 4; // Default to 4-hour intervals
    default:
      return 4;
  }
}
