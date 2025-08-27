"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  Home,
  BarChart3,
  FileText,
  Settings,
  ChevronLeft,
  ChevronRight,
} from "lucide-react";
import {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarHeader,
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
} from "@/components/ui/sidebar";
import { Button } from "@/components/ui/button";
import { useNavigationStore } from "@/store/navigation-store";
import { APP_CONFIG, ROUTES } from "@/lib/constants";
import { cn } from "@/lib/utils";

const navigationItems = [
  {
    title: "Dashboard",
    href: ROUTES.dashboard,
    icon: Home,
    description: "Energy consumption overview",
  },
  {
    title: "Analysis",
    href: ROUTES.analysis,
    icon: BarChart3,
    description: "Site comparison and trends",
  },
  {
    title: "Reporting",
    href: ROUTES.reporting,
    icon: FileText,
    description: "Export and generate reports",
  },
  {
    title: "Settings",
    href: ROUTES.settings,
    icon: Settings,
    description: "System configuration",
  },
];

export function MainSidebar() {
  const pathname = usePathname();
  const { isSidebarCollapsed, toggleSidebarCollapsed } = useNavigationStore();

  return (
    <Sidebar collapsible="icon" className="border-r bg-card">
      <SidebarHeader className="border-b p-6">
        <div className="flex items-center justify-between">
          <div
            className={cn(
              "flex items-center space-x-2 transition-opacity",
              isSidebarCollapsed && "opacity-0"
            )}
          >
            <div className="flex h-8 w-8 items-center justify-center rounded-lg bg-primary text-primary-foreground">
              <BarChart3 className="h-5 w-5" />
            </div>
            <div>
              <h1 className="text-sm font-semibold leading-none">
                {APP_CONFIG.name}
              </h1>
              <p className="text-xs text-muted-foreground">
                v{APP_CONFIG.version}
              </p>
            </div>
          </div>
          <Button
            variant="ghost"
            size="icon"
            onClick={toggleSidebarCollapsed}
            className="h-6 w-6"
          >
            {isSidebarCollapsed ? (
              <ChevronRight className="h-4 w-4" />
            ) : (
              <ChevronLeft className="h-4 w-4" />
            )}
          </Button>
        </div>
      </SidebarHeader>

      <SidebarContent className="p-2">
        <SidebarMenu>
          {navigationItems.map((item) => {
            const isActive = pathname === item.href;
            const Icon = item.icon;

            return (
              <SidebarMenuItem key={item.href}>
                <SidebarMenuButton
                  asChild
                  isActive={isActive}
                  tooltip={isSidebarCollapsed ? item.title : undefined}
                >
                  <Link href={item.href} className="flex items-center">
                    <Icon className="h-5 w-5" />
                    <span className="ml-3 font-medium">{item.title}</span>
                  </Link>
                </SidebarMenuButton>
              </SidebarMenuItem>
            );
          })}
        </SidebarMenu>
      </SidebarContent>

      <SidebarFooter className="border-t p-4">
        <div
          className={cn(
            "text-center text-xs text-muted-foreground transition-opacity",
            isSidebarCollapsed && "opacity-0"
          )}
        >
          © 2024 {APP_CONFIG.company}
        </div>
      </SidebarFooter>
    </Sidebar>
  );
}
