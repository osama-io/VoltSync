import { create } from "zustand";
import { persist } from "zustand/middleware";
import type { TimeRange, DateRange, EnergyData } from "@/types";
import {
  getDateRangeFromTimeRange,
  generateEnergyData,
  getIntervalHours,
} from "@/lib/mock-data-generator";
import { getPreviousDateRange } from "@/lib/date-utils";

export interface DashboardState {
  timeRange: TimeRange;
  customDateRange: DateRange | null;
  energyData: EnergyData[];
  previousEnergyData: EnergyData[];
  isLoading: boolean;
  error: string | null;
  lastUpdated: Date | null;
}

export interface DashboardActions {
  setTimeRange: (range: TimeRange, customRange?: DateRange) => void;
  setCustomDateRange: (range: DateRange) => void;
  loadEnergyData: (siteId: string) => Promise<void>;
  refreshData: (siteId: string) => Promise<void>;
  setLoading: (loading: boolean) => void;
  setError: (error: string | null) => void;
  clearError: () => void;
}

export const useDashboardStore = create<DashboardState & DashboardActions>()(
  persist(
    (set, get) => ({
      // State
      timeRange: "week",
      customDateRange: null,
      energyData: [],
      previousEnergyData: [],
      isLoading: false,
      error: null,
      lastUpdated: null,

      // Actions
      setTimeRange: async (range, customRange) => {
        set({ timeRange: range, customDateRange: customRange || null });

        // Auto-refresh data when time range changes
        const state = get();
        if (state.energyData.length > 0) {
          // Get siteId from first data point or use a default
          const siteId = state.energyData[0]?.siteId || "site-001";
          await get().loadEnergyData(siteId);
        }
      },

      setCustomDateRange: (range) => {
        set({ customDateRange: range, timeRange: "custom" });
      },

      loadEnergyData: async (siteId) => {
        try {
          set({ isLoading: true, error: null });

          const state = get();
          const dateRange = getDateRangeFromTimeRange(
            state.timeRange,
            state.customDateRange || undefined
          );

          const intervalHours = getIntervalHours(state.timeRange);

          // Generate current period data
          const energyData = generateEnergyData(
            siteId,
            dateRange,
            intervalHours
          );

          // Generate previous period data for comparison
          const previousDateRange = getPreviousDateRange(
            dateRange.from,
            dateRange.to
          );
          const previousEnergyData = generateEnergyData(
            siteId,
            previousDateRange,
            intervalHours
          );

          set({
            energyData,
            previousEnergyData,
            isLoading: false,
            lastUpdated: new Date(),
          });
        } catch (error) {
          set({
            isLoading: false,
            error:
              error instanceof Error
                ? error.message
                : "Failed to load energy data",
          });
        }
      },

      refreshData: async (siteId) => {
        await get().loadEnergyData(siteId);
      },

      setLoading: (loading) => set({ isLoading: loading }),

      setError: (error) => set({ error }),

      clearError: () => set({ error: null }),
    }),
    {
      name: "dashboard-storage",
      partialize: (state) => ({
        timeRange: state.timeRange,
        customDateRange: state.customDateRange,
        // Don't persist data as it should be refreshed
      }),
    }
  )
);
