"use client";

import { useMemo } from "react";
import {
  LineChart,
  Line,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
  ReferenceLine,
} from "recharts";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Skeleton } from "@/components/ui/skeleton";

import { formatDateForChart } from "@/lib/date-utils";
import { formatNumber, formatCurrency } from "@/lib/utils";
import { useDashboardStore } from "@/store/dashboard-store";
import { CHART_COLORS, DEFAULT_VALUES } from "@/lib/constants";
import type { TimeRange } from "@/types";

interface ConsumptionChartProps {
  className?: string;
  height?: number;
}

interface ChartDataPoint {
  timestamp: string;
  consumption: number;
  cost: number;
  peakDemand: number;
  formattedTime: string;
  formattedDate: string;
}

export function ConsumptionChart({
  className,
  height = DEFAULT_VALUES.chartHeight,
}: ConsumptionChartProps) {
  const { energyData, timeRange, isLoading, error, lastUpdated } =
    useDashboardStore();

  const chartData = useMemo(() => {
    if (!energyData || energyData.length === 0) return [];

    return energyData.map(
      (dataPoint): ChartDataPoint => ({
        timestamp: dataPoint.timestamp,
        consumption: dataPoint.consumption,
        cost: dataPoint.cost,
        peakDemand: dataPoint.peakDemand,
        formattedTime: formatDateForChart(dataPoint.timestamp, timeRange),
        formattedDate: new Date(dataPoint.timestamp).toLocaleDateString(),
      })
    );
  }, [energyData, timeRange]);

  const averageConsumption = useMemo(() => {
    if (chartData.length === 0) return 0;
    return (
      chartData.reduce((sum, d) => sum + d.consumption, 0) / chartData.length
    );
  }, [chartData]);

  const getChartTitle = (timeRange: TimeRange) => {
    switch (timeRange) {
      case "day":
        return "Hourly Energy Consumption";
      case "week":
        return "Daily Energy Consumption";
      case "month":
        return "Daily Energy Consumption";
      case "custom":
        return "Energy Consumption";
      default:
        return "Energy Consumption";
    }
  };

  const getChartDescription = (timeRange: TimeRange) => {
    switch (timeRange) {
      case "day":
        return "Energy usage throughout the day";
      case "week":
        return "Daily energy usage this week";
      case "month":
        return "Daily energy usage this month";
      case "custom":
        return "Energy usage for selected period";
      default:
        return "Energy usage over time";
    }
  };

  if (isLoading) {
    return (
      <Card className={className}>
        <CardHeader>
          <Skeleton className="h-6 w-48" />
          <Skeleton className="h-4 w-32" />
        </CardHeader>
        <CardContent>
          <Skeleton className="w-full" style={{ height }} />
        </CardContent>
      </Card>
    );
  }

  if (error) {
    return (
      <Card className={className}>
        <CardHeader>
          <CardTitle>Energy Consumption Chart</CardTitle>
          <CardDescription>Unable to load chart data</CardDescription>
        </CardHeader>
        <CardContent>
          <div
            className="flex items-center justify-center text-muted-foreground"
            style={{ height }}
          >
            <p>{error}</p>
          </div>
        </CardContent>
      </Card>
    );
  }

  if (chartData.length === 0) {
    return (
      <Card className={className}>
        <CardHeader>
          <CardTitle>{getChartTitle(timeRange)}</CardTitle>
          <CardDescription>No data available</CardDescription>
        </CardHeader>
        <CardContent>
          <div
            className="flex items-center justify-center text-muted-foreground"
            style={{ height }}
          >
            <p>No consumption data available for the selected period</p>
          </div>
        </CardContent>
      </Card>
    );
  }

  return (
    <Card className={className}>
      <CardHeader>
        <CardTitle>{getChartTitle(timeRange)}</CardTitle>
        <CardDescription>
          {getChartDescription(timeRange)}
          {lastUpdated && (
            <span className="ml-2 text-xs">
              • Last updated: {lastUpdated.toLocaleTimeString()}
            </span>
          )}
        </CardDescription>
      </CardHeader>
      <CardContent>
        <div className="chart-container" style={{ height }}>
          <ResponsiveContainer width="100%" height="100%">
            <LineChart
              data={chartData}
              margin={{
                top: 20,
                right: 30,
                left: 20,
                bottom: 5,
              }}
            >
              <CartesianGrid strokeDasharray="3 3" className="stroke-muted" />
              <XAxis
                dataKey="formattedTime"
                className="fill-muted-foreground text-xs"
                tick={{ fontSize: 12 }}
                tickLine={{ stroke: "hsl(var(--muted))" }}
              />
              <YAxis
                className="fill-muted-foreground text-xs"
                tick={{ fontSize: 12 }}
                tickLine={{ stroke: "hsl(var(--muted))" }}
                tickFormatter={(value) => `${formatNumber(value, 0)}`}
                label={{
                  value: "kWh",
                  angle: -90,
                  position: "insideLeft",
                  className: "fill-muted-foreground",
                }}
              />

              {/* Average consumption reference line */}
              <ReferenceLine
                y={averageConsumption}
                stroke={CHART_COLORS.quaternary}
                strokeDasharray="5 5"
                label={{
                  value: `Avg: ${formatNumber(averageConsumption, 1)} kWh`,
                  position: "top",
                  className: "fill-muted-foreground text-xs",
                }}
              />

              <Tooltip
                content={({ active, payload, label }) => {
                  if (active && payload && payload.length) {
                    const data = payload[0].payload as ChartDataPoint;
                    return (
                      <div className="rounded-lg border bg-background p-3 shadow-md">
                        <div className="grid grid-cols-1 gap-2">
                          <div className="flex flex-col">
                            <span className="text-xs text-muted-foreground">
                              {data.formattedDate}
                            </span>
                            <span className="text-sm font-medium">{label}</span>
                          </div>
                          <div className="grid grid-cols-2 gap-4 text-sm">
                            <div>
                              <span className="text-muted-foreground">
                                Consumption:
                              </span>
                              <span className="ml-1 font-medium">
                                {formatNumber(data.consumption, 1)} kWh
                              </span>
                            </div>
                            <div>
                              <span className="text-muted-foreground">
                                Cost:
                              </span>
                              <span className="ml-1 font-medium">
                                {formatCurrency(data.cost)}
                              </span>
                            </div>
                          </div>
                          <div>
                            <span className="text-muted-foreground">
                              Peak Demand:
                            </span>
                            <span className="ml-1 font-medium">
                              {formatNumber(data.peakDemand, 1)} kW
                            </span>
                          </div>
                        </div>
                      </div>
                    );
                  }
                  return null;
                }}
              />

              <Line
                type="monotone"
                dataKey="consumption"
                stroke={CHART_COLORS.primary}
                strokeWidth={2}
                dot={{
                  fill: CHART_COLORS.primary,
                  strokeWidth: 0,
                  r: 4,
                }}
                activeDot={{
                  r: 6,
                  stroke: CHART_COLORS.primary,
                  strokeWidth: 2,
                  fill: "hsl(var(--background))",
                }}
                connectNulls={false}
              />
            </LineChart>
          </ResponsiveContainer>
        </div>
      </CardContent>
    </Card>
  );
}
