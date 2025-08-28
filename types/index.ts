// Main type exports for the EMS application

export type TimeRange = "day" | "week" | "month" | "custom";

export interface DateRange {
  from: Date;
  to: Date;
}

export interface Site {
  id: string;
  name: string;
  address: string;
  tariff: number; // PKR per kWh
  organizationId: string;
}

export interface EnergyData {
  timestamp: string;
  consumption: number; // kWh
  cost: number; // PKR
  peakDemand: number; // kW
  siteId: string;
}

export interface KPIMetric {
  title: string;
  value: string;
  change: number;
  changeType: "increase" | "decrease";
  period: string;
  icon?: string;
}

export interface EnhancedKPIMetric {
  value: number;
  change: number;
  insight: string;
}

export interface KPIMetrics {
  consumption: EnhancedKPIMetric;
  cost: EnhancedKPIMetric;
  peakDemand: EnhancedKPIMetric;
  averagePower: EnhancedKPIMetric;
}

export interface User {
  id: string;
  email: string;
  name: string;
  role: "admin" | "manager" | "viewer";
  organizationId: string;
}

export interface Organization {
  id: string;
  name: string;
  sites: Site[];
}

export interface ChartConfig {
  height: number;
  colors: string[];
  showGrid: boolean;
  showTooltip: boolean;
  animations: boolean;
}

export interface ExportConfig {
  siteId: string;
  dateRange: DateRange;
  format: "csv" | "excel";
  includeMetadata: boolean;
}
