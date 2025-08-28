import {
  addDays,
  startOfDay,
  startOfWeek,
  startOfMonth,
} from "date-fns";
import type { EnergyData, TimeRange, DateRange, KPIMetrics } from "@/types";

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
 * Generate AI insights for each KPI based on data patterns
 */
function generateAIInsights(
  currentData: EnergyData[],
  previousData: EnergyData[]
): {
  consumption: string;
  cost: string;
  peakDemand: string;
  averagePower: string;
} {
  // Find peak consumption hour
  const peakConsumptionPoint = currentData.reduce((max, point) =>
    point.consumption > max.consumption ? point : max
  );
  const peakHour = new Date(peakConsumptionPoint.timestamp).getHours();
  
  // Find lowest consumption hour
  const lowConsumptionPoint = currentData.reduce((min, point) =>
    point.consumption < min.consumption ? point : min
  );
  const lowHour = new Date(lowConsumptionPoint.timestamp).getHours();

  // Find most costly hour
  const costlyPoint = currentData.reduce((max, point) =>
    point.cost > max.cost ? point : max
  );
  const costlyHour = new Date(costlyPoint.timestamp).getHours();

  // Find peak demand hour
  const peakDemandPoint = currentData.reduce((max, point) =>
    point.peakDemand > max.peakDemand ? point : max
  );
  const peakDemandHour = new Date(peakDemandPoint.timestamp).getHours();

  // Calculate percentage changes
  const currentConsumption = currentData.reduce((sum, p) => sum + p.consumption, 0);
  const previousConsumption = previousData.reduce((sum, p) => sum + p.consumption, 0);
  const consumptionChange = previousConsumption === 0 ? 0 : ((currentConsumption - previousConsumption) / previousConsumption) * 100;

  const currentCost = currentData.reduce((sum, p) => sum + p.cost, 0);
  const previousCost = previousData.reduce((sum, p) => sum + p.cost, 0);
  const costChange = previousCost === 0 ? 0 : ((currentCost - previousCost) / previousCost) * 100;

  const currentPeakDemand = Math.max(...currentData.map(p => p.peakDemand));
  const previousPeakDemand = Math.max(...previousData.map(p => p.peakDemand));
  const peakDemandChange = previousPeakDemand === 0 ? 0 : ((currentPeakDemand - previousPeakDemand) / previousPeakDemand) * 100;

  const currentAvgPower = currentData.reduce((sum, p) => sum + p.consumption, 0) / currentData.length;
  const previousAvgPower = previousData.reduce((sum, p) => sum + p.consumption, 0) / previousData.length;
  const avgPowerChange = previousAvgPower === 0 ? 0 : ((currentAvgPower - previousAvgPower) / previousAvgPower) * 100;

  // Format hours
  const formatHour = (hour: number) => {
    if (hour === 0) return "12:00 AM";
    if (hour < 12) return `${hour}:00 AM`;
    if (hour === 12) return "12:00 PM";
    return `${hour - 12}:00 PM`;
  };

  // Check if hour is business hours (9 AM - 5 PM)
  const isBusinessHours = (hour: number) => hour >= 9 && hour <= 17;

  return {
    consumption: Math.abs(consumptionChange) > 5
      ? consumptionChange > 0
        ? `Main usage spike occurred at ${formatHour(peakHour)}.`
        : `Lowest consumption was at ${formatHour(lowHour)}.`
      : "Usage consistent with previous period.",

    cost: Math.abs(costChange) > 5
      ? costChange > 0
        ? `${formatHour(costlyHour)} was the most costly hour.`
        : `Savings driven by low usage at ${formatHour(lowHour)}.`
      : "Cost distribution is normal.",

    peakDemand: Math.abs(peakDemandChange) > 5
      ? isBusinessHours(peakDemandHour)
        ? `Peak occurred at ${formatHour(peakDemandHour)}, as expected.`
        : `Unusual peak at ${formatHour(peakDemandHour)} outside of business hours.`
      : "Peak demand is stable.",

    averagePower: Math.abs(avgPowerChange) > 5
      ? avgPowerChange > 0
        ? `Baseload ${Math.abs(avgPowerChange).toFixed(1)}% higher than previous period.`
        : `Baseload ${Math.abs(avgPowerChange).toFixed(1)}% lower than previous period.`
      : "Overnight usage is stable."
  };
}

/**
 * Generate aggregated KPI metrics from energy data
 */
export function calculateKPIMetrics(
  data: EnergyData[],
  previousData: EnergyData[]
): KPIMetrics {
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

  // Generate AI insights
  const insights = generateAIInsights(data, previousData);

  return {
    consumption: {
      value: currentConsumption,
      change: calculateChange(currentConsumption, previousConsumption),
      insight: insights.consumption,
    },
    cost: {
      value: currentCost,
      change: calculateChange(currentCost, previousCost),
      insight: insights.cost,
    },
    peakDemand: {
      value: currentPeakDemand,
      change: calculateChange(currentPeakDemand, previousPeakDemand),
      insight: insights.peakDemand,
    },
    averagePower: {
      value: currentAveragePower,
      change: calculateChange(currentAveragePower, previousAveragePower),
      insight: insights.averagePower,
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
