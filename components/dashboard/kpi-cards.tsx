"use client";

import { useMemo } from "react";
import { TrendingUp, TrendingDown } from "lucide-react";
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

  const getComparisonText = (change: number, timeRange: TimeRange) => {
    const period = getPeriodText(timeRange);

    if (Math.abs(change) < 1) {
      return {
        text: `Similar to ${period}`,
        icon: TrendingUp,
        iconColor: "text-muted-foreground",
      };
    }

    if (change > 0) {
      return {
        text: `Higher than ${period}`,
        icon: TrendingUp,
        iconColor: "text-orange-500",
      };
    }

    return {
      text: `Lower than ${period}`,
      icon: TrendingDown,
      iconColor: "text-green-500",
    };
  };

  const getPeriodText = (timeRange: TimeRange) => {
    switch (timeRange) {
      case "day":
        return "yesterday";
      case "week":
        return "last week";
      case "month":
        return "last month";
      case "custom":
        return "previous period";
      default:
        return "previous period";
    }
  };

  const getPercentageColor = (change: number) => {
    if (Math.abs(change) < 1) return "bg-muted text-muted-foreground";
    if (change > 0)
      return "bg-orange-100 text-orange-700 dark:bg-orange-900/20 dark:text-orange-400";
    return "bg-green-100 text-green-700 dark:bg-green-900/20 dark:text-green-400";
  };

  if (isLoading) {
    return (
      <div
        className={cn("grid gap-4 md:grid-cols-2 lg:grid-cols-4", className)}
      >
        {Array.from({ length: 4 }).map((_, i) => (
          <Card key={i}>
            <CardContent className="p-6">
              <div className="space-y-4">
                <div className="flex items-center justify-between">
                  <Skeleton className="h-4 w-24" />
                  <Skeleton className="h-5 w-12" />
                </div>
                <Skeleton className="h-8 w-28" />
                <div className="space-y-1">
                  <Skeleton className="h-4 w-32" />
                  <Skeleton className="h-3 w-36" />
                </div>
              </div>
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
      insight: metrics.consumption.insight,
    },
    {
      title: "Energy Cost",
      value: formatCurrency(metrics.cost.value),
      change: metrics.cost.change,
      insight: metrics.cost.insight,
    },
    {
      title: "Peak Demand",
      value: `${formatNumber(metrics.peakDemand.value, 1)} kW`,
      change: metrics.peakDemand.change,
      insight: metrics.peakDemand.insight,
    },
    {
      title: "Average Power",
      value: `${formatNumber(metrics.averagePower.value, 1)} kW`,
      change: metrics.averagePower.change,
      insight: metrics.averagePower.insight,
    },
  ];

  return (
    <div className={cn("grid gap-4 md:grid-cols-2 lg:grid-cols-4", className)}>
      {kpiData.map((kpi, index) => {
        const comparison = getComparisonText(kpi.change, timeRange);
        const ComparisonIcon = comparison.icon;

        return (
          <Card
            key={index}
            className="transition-all duration-200 hover:shadow-md"
          >
            <CardContent className="p-6">
              <div className="space-y-4">
                {/* Top section - title and number grouped closely */}
                <div className="space-y-1">
                  <div className="flex items-center justify-between">
                    <div className="text-sm font-medium text-muted-foreground">
                      {kpi.title}
                    </div>
                    <Badge
                      variant="outline"
                      className={cn(
                        "text-xs font-medium",
                        getPercentageColor(kpi.change)
                      )}
                    >
                      {kpi.change > 0 && <TrendingUp className="mr-1 h-3 w-3" />}
                      {kpi.change < 0 && (
                        <TrendingDown className="mr-1 h-3 w-3" />
                      )}
                      {Math.abs(kpi.change) < 1
                        ? "~0%"
                        : `${kpi.change > 0 ? "+" : ""}${formatNumber(kpi.change, 1)}%`}
                    </Badge>
                  </div>

                  {/* Main value - close to title, bigger */}
                  <div className="text-3xl font-semibold tabular-nums text-foreground">
                    {kpi.value}
                  </div>
                </div>

                {/* Bottom section with comparison and insight */}
                <div className="space-y-1">
                  {/* Comparison line with arrow at the end */}
                  <div className="flex items-center justify-between text-sm font-medium">
                    <span className="text-foreground">{comparison.text}</span>
                    <ComparisonIcon
                      className={cn("h-4 w-4", comparison.iconColor)}
                    />
                  </div>

                  {/* AI Insight line */}
                  <div className="text-xs leading-relaxed text-muted-foreground">
                    {kpi.insight}
                  </div>
                </div>
              </div>
            </CardContent>
          </Card>
        );
      })}
    </div>
  );
}
