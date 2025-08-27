import { create } from "zustand";
import { persist } from "zustand/middleware";

export type Theme = "light" | "dark" | "system";

export interface ThemeState {
  theme: Theme;
  systemTheme: "light" | "dark";
  resolvedTheme: "light" | "dark";
}

export interface ThemeActions {
  setTheme: (theme: Theme) => void;
  setSystemTheme: (theme: "light" | "dark") => void;
  toggleTheme: () => void;
}

export const useThemeStore = create<ThemeState & ThemeActions>()(
  persist(
    (set, get) => ({
      // State
      theme: "system",
      systemTheme: "light",
      resolvedTheme: "light",

      // Actions
      setTheme: (theme) => {
        const state = get();
        const resolvedTheme = theme === "system" ? state.systemTheme : theme;

        set({ theme, resolvedTheme });

        // Update DOM
        const root = document.documentElement;
        root.classList.remove("light", "dark");
        root.classList.add(resolvedTheme);
      },

      setSystemTheme: (systemTheme) => {
        const state = get();
        const resolvedTheme =
          state.theme === "system" ? systemTheme : state.theme;

        set({ systemTheme, resolvedTheme });

        // Update DOM if using system theme
        if (state.theme === "system") {
          const root = document.documentElement;
          root.classList.remove("light", "dark");
          root.classList.add(resolvedTheme);
        }
      },

      toggleTheme: () => {
        const state = get();
        const newTheme = state.resolvedTheme === "light" ? "dark" : "light";
        get().setTheme(newTheme);
      },
    }),
    {
      name: "theme-storage",
      partialize: (state) => ({ theme: state.theme }),
    }
  )
);
