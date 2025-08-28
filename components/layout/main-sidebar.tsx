"use client";

import * as React from "react";
import {
  BarChart3,
  FileText,
  Settings,
  HelpCircle,
  Search,
  Database,
  TrendingUp,
  Zap,
} from "lucide-react";

import { NavMain } from "@/components/nav-main";
import { NavReports } from "@/components/nav-reports";
import { NavSecondary } from "@/components/nav-secondary";
;
import {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarHeader,
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
} from "@/components/ui/sidebar";
import { APP_CONFIG, ROUTES } from "@/lib/constants";

const data = {
  navMain: [
    {
      title: "Dashboard",
      url: ROUTES.dashboard,
      icon: BarChart3,
    },
    {
      title: "Analysis",
      url: ROUTES.analysis,
      icon: TrendingUp,
    },
    {
      title: "Reporting",
      url: ROUTES.reporting,
      icon: FileText,
    },
  ],
  reports: [
    {
      name: "Energy Data",
      url: "#",
      icon: Database,
    },
    {
      name: "Consumption Reports",
      url: "#",
      icon: FileText,
    },
    {
      name: "Peak Demand Analysis",
      url: "#",
      icon: TrendingUp,
    },
  ],
  navSecondary: [
    {
      title: "Settings",
      url: ROUTES.settings,
      icon: Settings,
    },
    {
      title: "Get Help",
      url: "#",
      icon: HelpCircle,
    },
    {
      title: "Search",
      url: "#",
      icon: Search,
    },
  ],
};

export function MainSidebar({
  ...props
}: React.ComponentProps<typeof Sidebar>) {
  return (
    <Sidebar collapsible="icon" {...props}>
      <SidebarHeader>
        <SidebarMenu>
          <SidebarMenuItem>
            <SidebarMenuButton
              asChild
              size="lg"
              className="data-[slot=sidebar-menu-button]:!p-1.5"
            >
              <a href={ROUTES.dashboard}>
                <div className="flex aspect-square size-8 items-center justify-center rounded-lg bg-sidebar-primary text-sidebar-primary-foreground">
                  <Zap className="size-4" />
                </div>
                <div className="grid flex-1 text-left text-sm leading-tight">
                  <span className="truncate font-semibold">
                    {APP_CONFIG.name}
                  </span>
                  <span className="truncate text-xs">Energy Management</span>
                </div>
              </a>
            </SidebarMenuButton>
          </SidebarMenuItem>
        </SidebarMenu>
      </SidebarHeader>
      <SidebarContent>
        <NavMain items={data.navMain} />
        <NavReports items={data.reports} />
        <NavSecondary items={data.navSecondary} className="mt-auto" />
      </SidebarContent>
    </Sidebar>
  );
}
