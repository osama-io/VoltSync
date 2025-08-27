import { create } from "zustand";
import { persist } from "zustand/middleware";

export interface NavigationState {
  isSidebarOpen: boolean;
  isSidebarCollapsed: boolean;
  isMobile: boolean;
  activeRoute: string;
}

export interface NavigationActions {
  toggleSidebar: () => void;
  setSidebarOpen: (open: boolean) => void;
  toggleSidebarCollapsed: () => void;
  setSidebarCollapsed: (collapsed: boolean) => void;
  setIsMobile: (isMobile: boolean) => void;
  setActiveRoute: (route: string) => void;
}

export const useNavigationStore = create<NavigationState & NavigationActions>()(
  persist(
    (set, get) => ({
      // State
      isSidebarOpen: true,
      isSidebarCollapsed: false,
      isMobile: false,
      activeRoute: "/",

      // Actions
      toggleSidebar: () =>
        set((state) => ({ isSidebarOpen: !state.isSidebarOpen })),

      setSidebarOpen: (open) => set({ isSidebarOpen: open }),

      toggleSidebarCollapsed: () =>
        set((state) => ({ isSidebarCollapsed: !state.isSidebarCollapsed })),

      setSidebarCollapsed: (collapsed) =>
        set({ isSidebarCollapsed: collapsed }),

      setIsMobile: (isMobile) => {
        const state = get();
        // Auto-collapse sidebar on mobile
        if (isMobile && !state.isSidebarCollapsed) {
          set({ isMobile, isSidebarCollapsed: true });
        } else {
          set({ isMobile });
        }
      },

      setActiveRoute: (route) => set({ activeRoute: route }),
    }),
    {
      name: "navigation-storage",
      partialize: (state) => ({
        isSidebarCollapsed: state.isSidebarCollapsed,
        // Don't persist mobile state or sidebar open state
      }),
    }
  )
);
