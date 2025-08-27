import { useState, useEffect } from "react";
import { BREAKPOINTS } from "@/lib/constants";

export function useResponsive() {
  const [windowSize, setWindowSize] = useState({
    width: 0,
    height: 0,
  });

  useEffect(() => {
    function handleResize() {
      setWindowSize({
        width: window.innerWidth,
        height: window.innerHeight,
      });
    }

    // Set initial size
    handleResize();

    window.addEventListener("resize", handleResize);
    return () => window.removeEventListener("resize", handleResize);
  }, []);

  const isMobile = windowSize.width < BREAKPOINTS.md;
  const isTablet =
    windowSize.width >= BREAKPOINTS.md && windowSize.width < BREAKPOINTS.lg;
  const isDesktop = windowSize.width >= BREAKPOINTS.lg;
  const isLarge = windowSize.width >= BREAKPOINTS.xl;

  return {
    windowSize,
    isMobile,
    isTablet,
    isDesktop,
    isLarge,
    breakpoints: BREAKPOINTS,
  };
}
