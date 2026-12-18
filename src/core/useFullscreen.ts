import { useCallback, useEffect, useState } from 'react';

interface FullscreenDocument extends Document {
  webkitFullscreenElement?: Element | null;
  webkitExitFullscreen?: () => Promise<void> | void;
  webkitFullscreenEnabled?: boolean;
}

interface FullscreenElement extends HTMLElement {
  webkitRequestFullscreen?: () => Promise<void> | void;
}

interface StandaloneNavigator extends Navigator {
  standalone?: boolean;
}

function getIsStandalonePwa(): boolean {
  if (typeof window === 'undefined') return false;
  const nav = window.navigator as StandaloneNavigator;
  return Boolean(
    nav.standalone ||
      window.matchMedia?.('(display-mode: standalone)').matches ||
      window.matchMedia?.('(display-mode: fullscreen)').matches
  );
}

function getIsFullscreen(): boolean {
  if (typeof document === 'undefined') return false;
  const doc = document as FullscreenDocument;
  return Boolean(doc.fullscreenElement || doc.webkitFullscreenElement || getIsStandalonePwa());
}

function getFullscreenSupported(): boolean {
  if (typeof document === 'undefined') return false;
  const doc = document as FullscreenDocument;
  const root = document.documentElement as FullscreenElement;
  return Boolean(
    doc.fullscreenEnabled ||
      doc.webkitFullscreenEnabled ||
      typeof root.requestFullscreen === 'function' ||
      typeof root.webkitRequestFullscreen === 'function'
  );
}

export function useFullscreen() {
  const [isFullscreen, setIsFullscreen] = useState<boolean>(getIsFullscreen);
  const [iosHintOpen, setIosHintOpen] = useState<boolean>(false);
  const supported = getFullscreenSupported();
  const isStandalone = getIsStandalonePwa();

  useEffect(() => {
    if (typeof document === 'undefined') return;
    const sync = () => setIsFullscreen(getIsFullscreen());
    document.addEventListener('fullscreenchange', sync);
    document.addEventListener('webkitfullscreenchange', sync);
    return () => {
      document.removeEventListener('fullscreenchange', sync);
      document.removeEventListener('webkitfullscreenchange', sync);
    };
  }, []);

  const enterFullscreen = useCallback(async () => {
    if (typeof document === 'undefined') return;
    if (!supported) {
      // iPhone Safari does not expose Fullscreen API; nudge browser chrome & show PWA tip
      try {
        window.scrollTo(0, 1);
      } catch {
        // Ignore
      }
      setIosHintOpen(true);
      return;
    }

    const root = document.documentElement as FullscreenElement;
    try {
      if (typeof root.requestFullscreen === 'function') {
        await root.requestFullscreen({ navigationUI: 'hide' });
      } else if (typeof root.webkitRequestFullscreen === 'function') {
        await root.webkitRequestFullscreen();
      }
      setIsFullscreen(getIsFullscreen());
    } catch {
      // If browser blocks programmatic fullscreen, gently show mobile fullscreen tip
      setIosHintOpen(true);
    }
  }, [supported]);

  const exitFullscreen = useCallback(async () => {
    if (typeof document === 'undefined') return;
    setIosHintOpen(false);
    const doc = document as FullscreenDocument;
    try {
      if (typeof doc.exitFullscreen === 'function' && doc.fullscreenElement) {
        await doc.exitFullscreen();
      } else if (typeof doc.webkitExitFullscreen === 'function' && doc.webkitFullscreenElement) {
        await doc.webkitExitFullscreen();
      }
      setIsFullscreen(getIsFullscreen());
    } catch {
      // Ignore
    }
  }, []);

  const toggleFullscreen = useCallback(async () => {
    if (getIsFullscreen() && !isStandalone) {
      await exitFullscreen();
    } else if (!isStandalone) {
      await enterFullscreen();
    }
  }, [enterFullscreen, exitFullscreen, isStandalone]);

  return {
    isFullscreen,
    supported,
    isStandalone,
    iosHintOpen,
    dismissIosHint: () => setIosHintOpen(false),
    enterFullscreen,
    exitFullscreen,
    toggleFullscreen,
  };
}
