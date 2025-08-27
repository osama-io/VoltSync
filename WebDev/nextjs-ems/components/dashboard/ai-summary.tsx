"use client";

import { useMemo } from "react";
import {
  Brain,
  TrendingUp,
  TrendingDown,
  AlertCircle,
  CheckCircle,
} from "lucide-react";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Skeleton } from "@/components/ui/skeleton";
import { cn } from "@/lib/utils";
import { formatNumber, formatCurrency } from "@/lib/utils";
import { useDashboardStore } from "@/store/dashboard-store";
import { calculateKPIMetrics } from "@/lib/mock-data-generator";
import summaryData from "@/data/summaries.json";

interface AISummaryProps {
  className?: string;
}

interface SummaryInsight {
  type: "positive" | "negative" | "neutral" | "warning";
  icon: React.ComponentType<{ className?: string }>;
  title: string;
  description: string;
}

export function AISummary({ className }: AISummaryProps) {
  const { energyData, previousEnergyData, timeRange, isLoading, error } =
    useDashboardStore();

  const { summaryText, insights } = useMemo(() => {
    if (energyData.length === 0 || previousEnergyData.length === 0) {
      return { summaryText: "", insights: [] };
    }

    const metrics = calculateKPIMetrics(energyData, previousEnergyData);
    const insights: SummaryInsight[] = [];

    // Determine consumption level and get appropriate summary
    const consumptionChange = metrics.consumption.change;
    const costChange = metrics.cost.change;
    const peakDemandChange = metrics.peakDemand.change;

    let summaryType: "normal" | "high" | "low" = "normal";

    if (consumptionChange > 15) {
      summaryType = "high";
    } else if (consumptionChange < -10) {
      summaryType = "low";
    }

    const summaryText =
      (summaryData as Record<string, Record<string, string>>)[timeRange]?.[
        summaryType
      ] ||
      (summaryData as Record<string, Record<string, string>>).custom?.default ||
      "No insights available for the selected period.";

    // Generate insights based on metrics
    if (Math.abs(consumptionChange) > 10) {
      insights.push({
        type: consumptionChange > 0 ? "warning" : "positive",
        icon: consumptionChange > 0 ? TrendingUp : TrendingDown,
        title: `${consumptionChange > 0 ? "Increased" : "Decreased"} Consumption`,
        description: `Energy usage ${consumptionChange > 0 ? "increased" : "decreased"} by ${formatNumber(Math.abs(consumptionChange), 1)}% compared to the previous period.`,
      });
    }

    if (Math.abs(costChange) > 12) {
      insights.push({
        type: costChange > 0 ? "negative" : "positive",
        icon: costChange > 0 ? AlertCircle : CheckCircle,
        title: `Cost ${costChange > 0 ? "Impact" : "Savings"}`,
        description: `Energy costs ${costChange > 0 ? "increased" : "decreased"} by ${formatCurrency(Math.abs(metrics.cost.value - metrics.cost.value / (1 + costChange / 100)))}.`,
      });
    }

    if (Math.abs(peakDemandChange) > 15) {
      insights.push({
        type: peakDemandChange > 0 ? "warning" : "positive",
        icon: peakDemandChange > 0 ? AlertCircle : CheckCircle,
        title: "Peak Demand Change",
        description: `Peak demand ${peakDemandChange > 0 ? "increased" : "decreased"} by ${formatNumber(Math.abs(peakDemandChange), 1)}%, reaching ${formatNumber(metrics.peakDemand.value, 1)} kW.`,
      });
    }

    // Add efficiency insight
    if (insights.length === 0) {
      insights.push({
        type: "neutral",
        icon: CheckCircle,
        title: "Stable Operations",
        description:
          "Energy consumption patterns are within normal ranges with no significant deviations detected.",
      });
    }

    return { summaryText, insights };
  }, [energyData, previousEnergyData, timeRange]);

  const getInsightColor = (type: SummaryInsight["type"]) => {
    switch (type) {
      case "positive":
        return "bg-green-100 text-green-800 dark:bg-green-900 dark:text-green-200";
      case "negative":
        return "bg-red-100 text-red-800 dark:bg-red-900 dark:text-red-200";
      case "warning":
        return "bg-yellow-100 text-yellow-800 dark:bg-yellow-900 dark:text-yellow-200";
      case "neutral":
        return "bg-blue-100 text-blue-800 dark:bg-blue-900 dark:text-blue-200";
      default:
        return "bg-gray-100 text-gray-800 dark:bg-gray-900 dark:text-gray-200";
    }
  };

  if (isLoading) {
    return (
      <Card className={className}>
        <CardHeader>
          <Skeleton className="h-6 w-32" />
          <Skeleton className="h-4 w-24" />
        </CardHeader>
        <CardContent className="space-y-4">
          <Skeleton className="h-20 w-full" />
          <div className="space-y-2">
            <Skeleton className="h-4 w-full" />
            <Skeleton className="h-4 w-3/4" />
          </div>
        </CardContent>
      </Card>
    );
  }

  if (error) {
    return (
      <Card className={className}>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Brain className="h-5 w-5" />
            AI Insights
          </CardTitle>
          <CardDescription>Unable to generate insights</CardDescription>
        </CardHeader>
        <CardContent>
          <p className="text-muted-foreground">{error}</p>
        </CardContent>
      </Card>
    );
  }

  return (
    <Card className={className}>
      <CardHeader>
        <CardTitle className="flex items-center gap-2">
          <Brain className="h-5 w-5 text-primary" />
          AI Insights
        </CardTitle>
        <CardDescription>
          Automated analysis of your energy consumption patterns
        </CardDescription>
      </CardHeader>
      <CardContent className="space-y-6">
        {/* Main Summary Text */}
        <div className="rounded-lg bg-muted/50 p-4">
          <p className="text-sm leading-relaxed">{summaryText}</p>
        </div>

        {/* Key Insights */}
        {insights.length > 0 && (
          <div className="space-y-3">
            <h4 className="text-sm font-semibold text-muted-foreground">
              Key Insights
            </h4>
            <div className="space-y-3">
              {insights.map((insight, index) => {
                const Icon = insight.icon;
                return (
                  <div
                    key={index}
                    className="flex items-start gap-3 rounded-lg border p-3"
                  >
                    <div
                      className={cn(
                        "flex h-8 w-8 shrink-0 items-center justify-center rounded-full",
                        getInsightColor(insight.type)
                      )}
                    >
                      <Icon className="h-4 w-4" />
                    </div>
                    <div className="space-y-1">
                      <h5 className="text-sm font-medium">{insight.title}</h5>
                      <p className="text-xs text-muted-foreground">
                        {insight.description}
                      </p>
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        )}

        {/* Performance Badge */}
        <div className="flex items-center justify-between border-t pt-2">
          <span className="text-xs text-muted-foreground">
            Analysis confidence
          </span>
          <Badge variant="secondary" className="text-xs">
            {insights.length > 0 ? "High" : "Standard"}
          </Badge>
        </div>
      </CardContent>
    </Card>
  );
}
