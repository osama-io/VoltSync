import {
  format,
  parseISO,
  isValid,
  subDays,
  startOfDay,
  endOfDay,
} from "date-fns";

/**
 * Format date for display
 */
export function formatDate(
  date: Date | string,
  pattern: string = "PPP"
): string {
  const dateObj = typeof date === "string" ? parseISO(date) : date;

  if (!isValid(dateObj)) {
    return "Invalid Date";
  }

  return format(dateObj, pattern);
}

/**
 * Format date for chart display based on time range
 */
export function formatDateForChart(
  date: Date | string,
  timeRange: "day" | "week" | "month" | "custom"
): string {
  const dateObj = typeof date === "string" ? parseISO(date) : date;

  if (!isValid(dateObj)) {
    return "";
  }

  switch (timeRange) {
    case "day":
      return format(dateObj, "HH:mm");
    case "week":
      return format(dateObj, "EEE dd");
    case "month":
      return format(dateObj, "MMM dd");
    default:
      return format(dateObj, "MMM dd");
  }
}

/**
 * Get relative date range for comparison (previous period)
 */
export function getPreviousDateRange(
  from: Date,
  to: Date
): { from: Date; to: Date } {
  const duration = to.getTime() - from.getTime();
  const previousTo = subDays(from, 1);
  const previousFrom = new Date(previousTo.getTime() - duration);

  return {
    from: startOfDay(previousFrom),
    to: endOfDay(previousTo),
  };
}

/**
 * Check if date is today
 */
export function isToday(date: Date | string): boolean {
  const dateObj = typeof date === "string" ? parseISO(date) : date;
  const today = new Date();

  return dateObj.toDateString() === today.toDateString();
}

/**
 * Get time zone offset string
 */
export function getTimezoneOffset(): string {
  const offset = new Date().getTimezoneOffset();
  const hours = Math.floor(Math.abs(offset) / 60);
  const minutes = Math.abs(offset) % 60;
  const sign = offset <= 0 ? "+" : "-";

  return `${sign}${hours.toString().padStart(2, "0")}:${minutes.toString().padStart(2, "0")}`;
}

/**
 * Parse date string safely
 */
export function parseDate(dateString: string): Date | null {
  try {
    const parsed = parseISO(dateString);
    return isValid(parsed) ? parsed : null;
  } catch {
    return null;
  }
}

/**
 * Create date range for given number of days
 */
export function createDateRange(days: number): { from: Date; to: Date } {
  const to = new Date();
  const from = subDays(to, days);

  return {
    from: startOfDay(from),
    to: endOfDay(to),
  };
}
