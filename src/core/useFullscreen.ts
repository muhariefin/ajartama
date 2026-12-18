import { useCallback, useEffect, useState } from 'react';

interface FullscreenDocument extends Document {
  webkitFullscreenElement?: Element | null;
  webkitExitFullscreen?: () => Promise<void> | void;
  webkitFullscreenEnabled?: boolean;
}

interface FullscreenElement extends HTMLElement {
  webkitRequestFullscreen?: () => Promise<void> | void;
}

function getIsFullscreen(): boolean {
  if (typeof document === 'undefined') return false;
  const doc = document as FullscreenDocument;
  return Boolean(doc.fullscreenElement || doc.webkitFullscreenElement);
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
  const supported = getFullscreenSupported();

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
    const root = document.documentElement as FullscreenElement;
    try {
      if (typeof root.requestFullscreen === 'function') {
        await root.requestFullscreen();
      } else if (typeof root.webkitRequestFullscreen === 'function') {
        await root.webkitRequestFullscreen();
      }
      setIsFullscreen(getIsFullscreen());
    } catch {
      // Gracefully ignore browser gesture / policy rejections
    }
  }, []);

  const exitFullscreen = useCallback(async () => {
    if (typeof document === 'undefined') return;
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
    if (getIsFullscreen()) {
      await exitFullscreen();
    } else {
      await enterFullscreen();
    }
  }, [enterFullscreen, exitFullscreen]);

  return {
    isFullscreen,
    supported,
    enterFullscreen,
    exitFullscreen,
    toggleFullscreen,
  };
}
