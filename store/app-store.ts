import { create } from "zustand";

export interface AppState {
  isInitialized: boolean;
  isLoading: boolean;
  error: string | null;
  lastUpdated: Date | null;
}

export interface AppActions {
  initialize: () => void;
  setLoading: (loading: boolean) => void;
  setError: (error: string | null) => void;
  clearError: () => void;
  setLastUpdated: (date: Date) => void;
}

export const useAppStore = create<AppState & AppActions>((set) => ({
  // State
  isInitialized: false,
  isLoading: false,
  error: null,
  lastUpdated: null,

  // Actions
  initialize: () => set({ isInitialized: true, lastUpdated: new Date() }),
  setLoading: (loading) => set({ isLoading: loading }),
  setError: (error) => set({ error }),
  clearError: () => set({ error: null }),
  setLastUpdated: (date) => set({ lastUpdated: date }),
}));
