"use client";

import { useEffect } from "react";
import { SidebarProvider, SidebarInset } from "@/components/ui/sidebar";
import { MainSidebar } from "./main-sidebar";
import { MainHeader } from "./main-header";
import { useNavigationStore } from "@/store/navigation-store";
import { useAppStore } from "@/store/app-store";
import { useThemeStore } from "@/store/theme-store";
import { useResponsive } from "@/hooks/use-responsive";
import { useKeyboardNavigation } from "@/hooks/use-keyboard-navigation";

interface AppLayoutProps {
  children: React.ReactNode;
}

export function AppLayout({ children }: AppLayoutProps) {
  const { setIsMobile } = useNavigationStore();
  const { initialize } = useAppStore();
  const { setTheme, setSystemTheme, theme } = useThemeStore();
  const { isMobile } = useResponsive();

  // Initialize keyboard navigation
  useKeyboardNavigation();

  // Initialize theme system
  useEffect(() => {
    // Detect system theme
    const mediaQuery = window.matchMedia("(prefers-color-scheme: dark)");
    const systemTheme = mediaQuery.matches ? "dark" : "light";
    setSystemTheme(systemTheme);

    // Apply initial theme
    if (theme === "system") {
      setTheme("system");
    }

    // Listen for system theme changes
    const handleThemeChange = (e: MediaQueryListEvent) => {
      setSystemTheme(e.matches ? "dark" : "light");
    };

    mediaQuery.addEventListener("change", handleThemeChange);
    return () => mediaQuery.removeEventListener("change", handleThemeChange);
  }, [setSystemTheme, setTheme, theme]);

  // Update mobile state
  useEffect(() => {
    setIsMobile(isMobile);
  }, [isMobile, setIsMobile]);

  // Initialize app
  useEffect(() => {
    initialize();
  }, [initialize]);

  return (
    <SidebarProvider>
      <div className="flex min-h-screen w-full">
        <MainSidebar />
        <SidebarInset className="flex flex-1 flex-col">
          <MainHeader />
          <main className="flex-1 overflow-auto p-6">{children}</main>
        </SidebarInset>
      </div>
    </SidebarProvider>
  );
}
