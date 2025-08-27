"use client";

import { useMemo } from "react";
import {
  TrendingUp,
  TrendingDown,
  Zap,
  DollarSign,
  BarChart3,
  Activity,
} from "lucide-react";
import { Card, CardContent } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Skeleton } from "@/components/ui/skeleton";
import { cn } from "@/lib/utils";
import { formatNumber, formatCurrency } from "@/lib/utils";
import { calculateKPIMetrics } from "@/lib/mock-data-generator";
import { useDashboardStore } from "@/store/dashboard-store";
import type { TimeRange } from "@/types";

interface KPICardsProps {
  className?: string;
}

export function KPICards({ className }: KPICardsProps) {
  const { energyData, previousEnergyData, timeRange, isLoading, error } =
    useDashboardStore();

  const metrics = useMemo(() => {
    if (energyData.length === 0 || previousEnergyData.length === 0) {
      return null;
    }

    return calculateKPIMetrics(energyData, previousEnergyData);
  }, [energyData, previousEnergyData]);

  const getTimeRangeLabel = (timeRange: TimeRange) => {
    switch (timeRange) {
      case "day":
        return "Today";
      case "week":
        return "This Week";
      case "month":
        return "This Month";
      case "custom":
        return "Selected Period";
      default:
        return "Current Period";
    }
  };

  const getComparisonLabel = (timeRange: TimeRange) => {
    switch (timeRange) {
      case "day":
        return "vs yesterday";
      case "week":
        return "vs last week";
      case "month":
        return "vs last month";
      case "custom":
        return "vs previous period";
      default:
        return "vs previous";
    }
  };

  if (isLoading) {
    return (
      <div
        className={cn("grid gap-4 md:grid-cols-2 lg:grid-cols-4", className)}
      >
        {Array.from({ length: 4 }).map((_, i) => (
          <Card key={i}>
            <CardContent className="p-6">
              <div className="flex items-center justify-between space-y-0 pb-2">
                <Skeleton className="h-4 w-20" />
                <Skeleton className="h-4 w-16" />
              </div>
              <Skeleton className="mb-2 h-8 w-24" />
              <Skeleton className="h-4 w-20" />
            </CardContent>
          </Card>
        ))}
      </div>
    );
  }

  if (error || !metrics) {
    return (
      <div
        className={cn("grid gap-4 md:grid-cols-2 lg:grid-cols-4", className)}
      >
        <Card className="col-span-full">
          <CardContent className="p-6 text-center">
            <p className="text-muted-foreground">
              {error || "No data available"}
            </p>
          </CardContent>
        </Card>
      </div>
    );
  }

  const kpiData = [
    {
      title: "Total Consumption",
      value: `${formatNumber(metrics.consumption.value, 0)} kWh`,
      change: metrics.consumption.change,
      icon: Zap,
      description: getTimeRangeLabel(timeRange),
    },
    {
      title: "Energy Cost",
      value: formatCurrency(metrics.cost.value),
      change: metrics.cost.change,
      icon: DollarSign,
      description: getTimeRangeLabel(timeRange),
    },
    {
      title: "Peak Demand",
      value: `${formatNumber(metrics.peakDemand.value, 1)} kW`,
      change: metrics.peakDemand.change,
      icon: BarChart3,
      description: getTimeRangeLabel(timeRange),
    },
    {
      title: "Average Power",
      value: `${formatNumber(metrics.averagePower.value, 1)} kW`,
      change: metrics.averagePower.change,
      icon: Activity,
      description: "Average consumption rate",
    },
  ];

  return (
    <div className={cn("grid gap-4 md:grid-cols-2 lg:grid-cols-4", className)}>
      {kpiData.map((kpi, index) => {
        const isPositive = kpi.change > 0;
        const isNegative = kpi.change < 0;
        const changeColor = isPositive
          ? "text-red-600 dark:text-red-400" // Higher consumption is typically bad
          : isNegative
            ? "text-green-600 dark:text-green-400" // Lower consumption is typically good
            : "text-muted-foreground";

        const Icon = kpi.icon;

        return (
          <Card key={index} className="metric-card">
            <CardContent className="p-6">
              <div className="flex items-center justify-between space-y-0 pb-2">
                <h3 className="text-sm font-medium text-muted-foreground">
                  {kpi.title}
                </h3>
                <Icon className="h-4 w-4 text-muted-foreground" />
              </div>
              <div className="space-y-1">
                <div className="text-2xl font-bold">{kpi.value}</div>
                <div className="flex items-center space-x-2 text-xs">
                  <Badge
                    variant="secondary"
                    className={cn("px-1 py-0", changeColor)}
                  >
                    {isPositive && <TrendingUp className="mr-1 h-3 w-3" />}
                    {isNegative && <TrendingDown className="mr-1 h-3 w-3" />}
                    {formatNumber(Math.abs(kpi.change), 1)}%
                  </Badge>
                  <span className="text-muted-foreground">
                    {getComparisonLabel(timeRange)}
                  </span>
                </div>
                <p className="text-xs text-muted-foreground">
                  {kpi.description}
                </p>
              </div>
            </CardContent>
          </Card>
        );
      })}
    </div>
  );
}
