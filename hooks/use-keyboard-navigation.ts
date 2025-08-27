import { useEffect, useCallback } from "react";
import { useRouter } from "next/navigation";
import { ROUTES } from "@/lib/constants";

export function useKeyboardNavigation() {
  const router = useRouter();

  const handleKeyDown = useCallback(
    (event: KeyboardEvent) => {
      // Only handle keyboard navigation when no input/textarea is focused
      const target = event.target as HTMLElement;
      if (
        target.tagName === "INPUT" ||
        target.tagName === "TEXTAREA" ||
        target.contentEditable === "true"
      ) {
        return;
      }

      // Check for Ctrl/Cmd + key combinations
      if (event.ctrlKey || event.metaKey) {
        switch (event.key) {
          case "1":
            event.preventDefault();
            router.push(ROUTES.dashboard);
            break;
          case "2":
            event.preventDefault();
            router.push(ROUTES.analysis);
            break;
          case "3":
            event.preventDefault();
            router.push(ROUTES.reporting);
            break;
          case "4":
            event.preventDefault();
            router.push(ROUTES.settings);
            break;
        }
      }

      // Standalone key shortcuts
      switch (event.key) {
        case "?":
          // Show keyboard shortcuts help (could implement a modal)
          event.preventDefault();
          console.log("Keyboard shortcuts:", {
            "Ctrl/Cmd + 1": "Dashboard",
            "Ctrl/Cmd + 2": "Analysis",
            "Ctrl/Cmd + 3": "Reporting", 
            "Ctrl/Cmd + 4": "Settings",
            "Ctrl/Cmd + B": "Toggle Sidebar",
          });
          break;
      }
    },
    [router]
  );

  useEffect(() => {
    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [handleKeyDown]);

  return {
    shortcuts: {
      dashboard: "Ctrl/Cmd + 1",
      analysis: "Ctrl/Cmd + 2", 
      reporting: "Ctrl/Cmd + 3",
      settings: "Ctrl/Cmd + 4",
      toggleSidebar: "Ctrl/Cmd + B",
      help: "?",
    },
  };
} 