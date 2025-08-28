"use client";

import { useEffect } from "react";
import { Bell } from "lucide-react";
import { Button } from "@/components/ui/button";
import { SidebarTrigger } from "@/components/ui/sidebar";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { ThemeToggle } from "@/components/theme-toggle";
import { useSiteStore } from "@/store/site-store";
import { cn } from "@/lib/utils";

export function MainHeader() {
  const { sites, selectedSite, selectSite, loadSites } = useSiteStore();

  // Ensure sites are loaded when component mounts
  useEffect(() => {
    if (sites.length === 0) {
      loadSites();
    }
  }, [sites.length, loadSites]);

  const handleSiteChange = (siteId: string) => {
    selectSite(siteId);
  };

  return (
    <header className="flex h-16 items-center justify-between border-b bg-background px-6">
      <div className="flex items-center space-x-4">
        <SidebarTrigger className="-ml-1" />
        
        <div className="h-6 w-px bg-border" />

        <div className="flex flex-col">
          <h1 className="text-lg font-semibold">Dashboard</h1>
        </div>
      </div>

      <div className="flex items-center space-x-4">
        {/* Site Selector */}
        <Select value={selectedSite?.id || ""} onValueChange={handleSiteChange}>
          <SelectTrigger className="w-[280px]">
            <SelectValue placeholder="Select a site" />
          </SelectTrigger>
          <SelectContent>
            {sites.map((site) => (
              <SelectItem key={site.id} value={site.id}>
                <div className="flex items-center space-x-2">
                  <div
                    className={cn(
                      "h-2 w-2 rounded-full",
                      `bg-chart-${((parseInt(site.id) - 1) % 5) + 1}`
                    )}
                  />
                  <span>{site.name}</span>
                </div>
              </SelectItem>
            ))}
          </SelectContent>
        </Select>

        {/* Theme Toggle */}
        <ThemeToggle />

        {/* Notifications */}
        <Button variant="ghost" size="icon">
          <Bell className="h-5 w-5" />
        </Button>
      </div>
    </header>
  );
}
