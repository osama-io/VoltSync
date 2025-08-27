"use client";

import { useEffect } from "react";
import { RefreshCw } from "lucide-react";
import { Button } from "@/components/ui/button";
import { TimeFilter } from "@/components/dashboard/time-filter";
import { KPICards } from "@/components/dashboard/kpi-cards";
import { ConsumptionChart } from "@/components/dashboard/consumption-chart";
import { AISummary } from "@/components/dashboard/ai-summary";
import { useDashboardStore } from "@/store/dashboard-store";
import { useSiteStore } from "@/store/site-store";
import { useResponsive } from "@/hooks/use-responsive";

export default function DashboardPage() {
  const { selectedSite } = useSiteStore();
  const {
    energyData,
    isLoading,
    error,
    loadEnergyData,
    refreshData,
    lastUpdated,
  } = useDashboardStore();
  const { isMobile } = useResponsive();

  // Load initial data when component mounts or site changes
  useEffect(() => {
    if (selectedSite?.id) {
      loadEnergyData(selectedSite.id);
    }
  }, [selectedSite?.id, loadEnergyData]);

  const handleRefresh = () => {
    if (selectedSite?.id) {
      refreshData(selectedSite.id);
    }
  };

  return (
    <div className="container mx-auto p-6">
      <div className="space-y-6">
        {/* Page Header */}
        <div className="flex flex-col space-y-4 sm:flex-row sm:items-center sm:justify-between sm:space-y-0">
          <div>
            <h2 className="text-3xl font-bold tracking-tight">Dashboard</h2>
            <p className="text-muted-foreground">
              Monitor your energy consumption and performance metrics
              {selectedSite && (
                <span className="ml-2 text-sm">• {selectedSite.name}</span>
              )}
            </p>
          </div>

          <div className="flex items-center space-x-2">
            {lastUpdated && (
              <span className="text-xs text-muted-foreground">
                Last updated: {lastUpdated.toLocaleTimeString()}
              </span>
            )}
            <Button
              variant="outline"
              size="sm"
              onClick={handleRefresh}
              disabled={isLoading}
              className="flex items-center gap-2"
            >
              <RefreshCw
                className={`h-4 w-4 ${isLoading ? "animate-spin" : ""}`}
              />
              Refresh
            </Button>
          </div>
        </div>

        {/* Time Filter */}
        <TimeFilter className="w-full" />

        {/* Error State */}
        {error && (
          <div className="rounded-lg border border-destructive/50 bg-destructive/10 p-4">
            <p className="text-sm text-destructive">{error}</p>
          </div>
        )}

        {/* KPI Cards */}
        <KPICards />

        {/* Chart and AI Summary Grid */}
        <div className="grid gap-6 lg:grid-cols-3">
          {/* Consumption Chart - Takes up 2 columns on large screens */}
          <div className="lg:col-span-2">
            <ConsumptionChart height={isMobile ? 300 : 400} />
          </div>

          {/* AI Summary - Takes up 1 column on large screens */}
          <div className="lg:col-span-1">
            <AISummary />
          </div>
        </div>

        {/* Additional Information */}
        {energyData.length > 0 && (
          <div className="rounded-lg border bg-muted/30 p-4">
            <div className="grid gap-4 text-sm md:grid-cols-3">
              <div>
                <span className="font-medium">Data Points:</span>
                <span className="ml-2 text-muted-foreground">
                  {energyData.length} readings
                </span>
              </div>
              <div>
                <span className="font-medium">Site Tariff:</span>
                <span className="ml-2 text-muted-foreground">
                  PKR {selectedSite?.tariff}/kWh
                </span>
              </div>
              <div>
                <span className="font-medium">Update Frequency:</span>
                <span className="ml-2 text-muted-foreground">
                  Real-time simulation
                </span>
              </div>
            </div>
          </div>
        )}

        {/* No Data State */}
        {!isLoading && !error && energyData.length === 0 && (
          <div className="flex min-h-[200px] items-center justify-center rounded-lg border border-dashed">
            <div className="text-center">
              <p className="text-muted-foreground">No energy data available.</p>
              {selectedSite && (
                <Button
                  variant="outline"
                  className="mt-2"
                  onClick={handleRefresh}
                >
                  Load Data
                </Button>
              )}
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
