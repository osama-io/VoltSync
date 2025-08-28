"use client";

import { useEffect } from "react";
import { SidebarProvider, SidebarInset } from "@/components/ui/sidebar";
import { MainSidebar } from "./main-sidebar";
import { MainHeader } from "./main-header";
import { useNavigationStore } from "@/store/navigation-store";
import { useAppStore } from "@/store/app-store";
import { useSiteStore } from "@/store/site-store";
import { useResponsive } from "@/hooks/use-responsive";
import { useKeyboardNavigation } from "@/hooks/use-keyboard-navigation";

interface AppLayoutProps {
  children: React.ReactNode;
}

export function AppLayout({ children }: AppLayoutProps) {
  const { setIsMobile } = useNavigationStore();
  const { initialize } = useAppStore();
  const { isMobile } = useResponsive();

  // Initialize keyboard navigation
  useKeyboardNavigation();

  // Initialize stores with proper hydration
  useEffect(() => {
    // Hydrate site store
    useSiteStore.persist.rehydrate();

    // Initialize app
    initialize();
  }, [initialize]);

  // Update mobile state
  useEffect(() => {
    setIsMobile(isMobile);
  }, [isMobile, setIsMobile]);

  return (
    <SidebarProvider>
      <div className="flex min-h-screen w-full">
        <MainSidebar />
        <SidebarInset className="flex flex-1 flex-col">
          <MainHeader />
          <main className="flex-1 overflow-auto p-6">
            <div className="mx-auto w-full rounded-xl bg-background">
              {children}
            </div>
          </main>
        </SidebarInset>
      </div>
    </SidebarProvider>
  );
}
