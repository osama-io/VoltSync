import { create } from "zustand";
import { persist } from "zustand/middleware";
import type { Site } from "@/types";
import sitesData from "@/data/sites.json";

export interface SiteState {
  sites: Site[];
  selectedSite: Site | null;
  isLoading: boolean;
}

export interface SiteActions {
  loadSites: () => void;
  selectSite: (siteId: string) => void;
  setSelectedSite: (site: Site) => void;
}

export const useSiteStore = create<SiteState & SiteActions>()(
  persist(
    (set, get) => ({
      // State
      sites: [],
      selectedSite: null,
      isLoading: false,

      // Actions
      loadSites: () => {
        const currentState = get();
        if (currentState.isLoading || currentState.sites.length > 0) {
          return; // Prevent duplicate loading
        }

        set({ isLoading: true });
        // Simulate loading from mock data
        setTimeout(() => {
          const sites = sitesData as Site[];
          const state = get();
          set({
            sites,
            selectedSite: state.selectedSite || sites[0], // Default to first site
            isLoading: false,
          });
        }, 100);
      },

      selectSite: (siteId) => {
        const state = get();
        const site = state.sites.find((s) => s.id === siteId);
        if (site) {
          set({ selectedSite: site });
        }
      },

      setSelectedSite: (site) => set({ selectedSite: site }),
    }),
    {
      name: "site-storage",
      partialize: (state) => ({
        selectedSite: state.selectedSite,
        // Don't persist sites array as it's loaded from mock data
      }),
      skipHydration: true, // This helps with SSR hydration issues
    }
  )
);
