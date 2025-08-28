"use client";

import { useState } from "react";
import { CalendarIcon, ChevronLeftIcon, ChevronRightIcon } from "lucide-react";
import { format } from "date-fns";
import { cn } from "@/lib/utils";
import { Button } from "@/components/ui/button";
import { Calendar } from "@/components/ui/calendar";
import {
  Popover,
  PopoverContent,
  PopoverTrigger,
} from "@/components/ui/popover";
import { ToggleGroup, ToggleGroupItem } from "@/components/ui/toggle-group";
import type { TimeRange, DateRange } from "@/types";
import { useDashboardStore } from "@/store/dashboard-store";

interface TimeFilterProps {
  className?: string;
}

export function TimeFilter({ className }: TimeFilterProps) {
  const { timeRange, customDateRange, setTimeRange, setCustomDateRange } =
    useDashboardStore();
  const [isCalendarOpen, setIsCalendarOpen] = useState(false);

  const handleTimeRangeChange = (value: string) => {
    if (value && value !== timeRange) {
      setTimeRange(value as TimeRange);
    }
  };

  const handleCustomDateRange = (range: any) => {
    if (range?.from && range?.to) {
      setCustomDateRange({ from: range.from, to: range.to });
      setIsCalendarOpen(false);
    }
  };

  const navigateTimeRange = (direction: "prev" | "next") => {
    const state = useDashboardStore.getState();
    let newRange: DateRange;

    if (timeRange === "custom" && customDateRange) {
      const duration =
        customDateRange.to.getTime() - customDateRange.from.getTime();
      if (direction === "next") {
        newRange = {
          from: new Date(customDateRange.from.getTime() + duration),
          to: new Date(customDateRange.to.getTime() + duration),
        };
      } else {
        newRange = {
          from: new Date(customDateRange.from.getTime() - duration),
          to: new Date(customDateRange.to.getTime() - duration),
        };
      }
      setCustomDateRange(newRange);
    } else {
      // For predefined ranges, we'll refresh the data which will get current period
      // This is a simplified approach - could be enhanced to actually navigate periods
      state.refreshData(state.energyData[0]?.siteId || "site-001");
    }
  };

  const getDisplayRange = () => {
    if (timeRange === "custom" && customDateRange) {
      return `${format(customDateRange.from, "MMM d")} - ${format(customDateRange.to, "MMM d, yyyy")}`;
    }

    switch (timeRange) {
      case "day":
        return "Today";
      case "week":
        return "This Week";
      case "month":
        return "This Month";
      default:
        return "Select Range";
    }
  };

  return (
    <div className={cn("flex items-center space-x-4", className)}>
      {/* Time Range Toggle */}
      <ToggleGroup
        type="single"
        value={timeRange}
        onValueChange={handleTimeRangeChange}
        className="h-10 rounded-lg border bg-background p-1"
      >
        <ToggleGroupItem
          value="day"
          className="h-8 px-3 py-2 data-[state=on]:rounded-md data-[state=on]:bg-foreground data-[state=on]:text-background"
        >
          Day
        </ToggleGroupItem>
        <ToggleGroupItem
          value="week"
          className="h-8 px-3 py-2 data-[state=on]:rounded-md data-[state=on]:bg-foreground data-[state=on]:text-background"
        >
          Week
        </ToggleGroupItem>
        <ToggleGroupItem
          value="month"
          className="h-8 px-3 py-2 data-[state=on]:rounded-md data-[state=on]:bg-foreground data-[state=on]:text-background"
        >
          Month
        </ToggleGroupItem>
      </ToggleGroup>

      {/* Custom Date Range Picker */}
      <Popover open={isCalendarOpen} onOpenChange={setIsCalendarOpen}>
        <PopoverTrigger asChild>
          <Button
            variant={timeRange === "custom" ? "default" : "outline"}
            className="h-10 px-3 py-2"
          >
            <CalendarIcon className="mr-2 h-4 w-4" />
            Custom
          </Button>
        </PopoverTrigger>
        <PopoverContent className="w-auto p-0" align="start">
          <Calendar
            mode="range"
            selected={
              customDateRange
                ? {
                    from: customDateRange.from,
                    to: customDateRange.to,
                  }
                : undefined
            }
            onSelect={handleCustomDateRange}
            numberOfMonths={2}
            initialFocus
          />
        </PopoverContent>
      </Popover>

      {/* Navigation Arrows */}
      <div className="flex items-center space-x-1">
        <Button
          variant="outline"
          size="icon"
          onClick={() => navigateTimeRange("prev")}
          className="h-10 w-10"
        >
          <ChevronLeftIcon className="h-4 w-4" />
        </Button>
        <Button
          variant="outline"
          size="icon"
          onClick={() => navigateTimeRange("next")}
          className="h-10 w-10"
        >
          <ChevronRightIcon className="h-4 w-4" />
        </Button>
      </div>

      {/* Current Range Display */}
      <div className="hidden text-sm text-muted-foreground sm:block">
        {getDisplayRange()}
      </div>
    </div>
  );
}
