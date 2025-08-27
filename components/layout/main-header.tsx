"use client";

import { useEffect } from "react";
import { Bell, ChevronDown, Sun, Moon, Monitor } from "lucide-react";
import { Button } from "@/components/ui/button";
import { SidebarTrigger } from "@/components/ui/sidebar";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
  DropdownMenuSeparator,
} from "@/components/ui/dropdown-menu";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { Avatar, AvatarFallback, AvatarImage } from "@/components/ui/avatar";
import { Badge } from "@/components/ui/badge";
import { useSiteStore } from "@/store/site-store";
import { useThemeStore } from "@/store/theme-store";
import { APP_CONFIG } from "@/lib/constants";
import { cn } from "@/lib/utils";

export function MainHeader() {
  const { sites, selectedSite, selectSite } = useSiteStore();
  const { theme, setTheme, resolvedTheme } = useThemeStore();

  const handleSiteChange = (siteId: string) => {
    selectSite(siteId);
  };

  const getThemeIcon = () => {
    if (theme === "system") return <Monitor className="h-4 w-4" />;
    if (resolvedTheme === "dark") return <Moon className="h-4 w-4" />;
    return <Sun className="h-4 w-4" />;
  };

  return (
    <header className="flex h-16 items-center justify-between border-b bg-background px-6">
      <div className="flex items-center space-x-4">
        <SidebarTrigger className="md:hidden" />

        <div className="flex flex-col">
          <h1 className="text-lg font-semibold">
            {selectedSite ? selectedSite.name : "Energy Monitoring System"}
          </h1>
          <p className="text-sm text-muted-foreground">
            {selectedSite
              ? `Monitor your energy consumption and performance metrics • ${selectedSite.address}`
              : `Monitor your energy consumption and performance metrics • ${APP_CONFIG.company}`}
          </p>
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
                  <Badge variant="secondary" className="ml-2 text-xs">
                    {site.tariff}
                  </Badge>
                </div>
              </SelectItem>
            ))}
          </SelectContent>
        </Select>

        {/* Theme Toggle */}
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <Button variant="ghost" size="icon">
              {getThemeIcon()}
            </Button>
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end">
            <DropdownMenuItem onClick={() => setTheme("light")}>
              <Sun className="mr-2 h-4 w-4" />
              <span>Light</span>
            </DropdownMenuItem>
            <DropdownMenuItem onClick={() => setTheme("dark")}>
              <Moon className="mr-2 h-4 w-4" />
              <span>Dark</span>
            </DropdownMenuItem>
            <DropdownMenuItem onClick={() => setTheme("system")}>
              <Monitor className="mr-2 h-4 w-4" />
              <span>System</span>
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>

        {/* Notifications */}
        <Button variant="ghost" size="icon">
          <Bell className="h-5 w-5" />
        </Button>

        {/* User Menu */}
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <Button variant="ghost" className="flex items-center space-x-2">
              <Avatar className="h-8 w-8">
                <AvatarImage src="/placeholder-avatar.jpg" alt="User" />
                <AvatarFallback>JD</AvatarFallback>
              </Avatar>
              <div className="hidden text-left sm:block">
                <p className="text-sm font-medium">John Doe</p>
                <p className="text-xs text-muted-foreground">Administrator</p>
              </div>
              <ChevronDown className="h-4 w-4" />
            </Button>
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end" className="w-56">
            <DropdownMenuItem>Profile Settings</DropdownMenuItem>
            <DropdownMenuItem>Account Preferences</DropdownMenuItem>
            <DropdownMenuSeparator />
            <DropdownMenuItem>Help & Support</DropdownMenuItem>
            <DropdownMenuSeparator />
            <DropdownMenuItem className="text-destructive">
              Sign Out
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      </div>
    </header>
  );
}
