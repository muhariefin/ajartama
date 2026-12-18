/**
 * Lightweight zero-external-asset Web Audio engine producing warm, gentle
 * lo-fi acoustic/ambient school music beds and crisp tactile UI feedback SFX.
 * Unlocks safely on first user gesture and respects global mute state.
 */
class AudioManager {
  private ctx: AudioContext | null = null;
  private masterGain: GainNode | null = null;
  private bgmGain: GainNode | null = null;
  private loopTimer: number | null = null;
  private currentTrack: string | null = null;
  private muted = false;
  private stepIdx = 0;

  private ensureContext() {
    if (!this.ctx && typeof window !== 'undefined') {
      const AudioCtx = window.AudioContext || (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
      if (!AudioCtx) return;
      this.ctx = new AudioCtx();
      this.masterGain = this.ctx.createGain();
      this.masterGain.gain.value = this.muted ? 0 : 0.45;
      this.masterGain.connect(this.ctx.destination);

      this.bgmGain = this.ctx.createGain();
      this.bgmGain.gain.value = 0.22;
      this.bgmGain.connect(this.masterGain);
    }
    if (this.ctx && this.ctx.state === 'suspended') {
      this.ctx.resume().catch(() => {});
    }
  }

  public unlock() {
    this.ensureContext();
  }

  public setMuted(muted: boolean) {
    this.muted = muted;
    if (this.masterGain && this.ctx) {
      this.masterGain.gain.setTargetAtTime(muted ? 0 : 0.45, this.ctx.currentTime, 0.04);
    }
  }

  public isMuted() {
    return this.muted;
  }

  public playSfx(type: 'tap' | 'choice' | 'hub_select' | 'launch' | 'bell' | string) {
    if (this.muted) return;
    this.ensureContext();
    if (!this.ctx || !this.masterGain) return;

    const now = this.ctx.currentTime;
    const osc = this.ctx.createOscillator();
    const gain = this.ctx.createGain();

    if (type === 'choice' || type === 'launch') {
      osc.type = 'triangle';
      osc.frequency.setValueAtTime(523.25, now);
      osc.frequency.exponentialRampToValueAtTime(659.25, now + 0.08);
      gain.gain.setValueAtTime(0.18, now);
      gain.gain.exponentialRampToValueAtTime(0.001, now + 0.18);
    } else if (type === 'hub_select') {
      osc.type = 'sine';
      osc.frequency.setValueAtTime(440, now);
      osc.frequency.exponentialRampToValueAtTime(554.37, now + 0.06);
      gain.gain.setValueAtTime(0.12, now);
      gain.gain.exponentialRampToValueAtTime(0.001, now + 0.12);
    } else {
      // Soft page advance tap
      osc.type = 'sine';
      osc.frequency.setValueAtTime(380, now);
      osc.frequency.exponentialRampToValueAtTime(290, now + 0.05);
      gain.gain.setValueAtTime(0.1, now);
      gain.gain.exponentialRampToValueAtTime(0.001, now + 0.09);
    }

    osc.connect(gain);
    gain.connect(this.masterGain);
    osc.start(now);
    osc.stop(now + 0.22);
  }

  public setBgm(trackId: string | null) {
    if (trackId === this.currentTrack) return;
    this.currentTrack = trackId;
    if (this.loopTimer !== null) {
      window.clearInterval(this.loopTimer);
      this.loopTimer = null;
    }
    if (!trackId) return;

    const progressions: Record<string, number[][]> = {
      school_morning: [
        [261.63, 329.63, 392.0], // C major
        [220.0, 261.63, 329.63], // Am
        [174.61, 220.0, 261.63], // F
        [196.0, 246.94, 293.66], // G
      ],
      calm_indoor: [
        [293.66, 349.23, 440.0], // Dm
        [233.08, 293.66, 349.23], // Bb
        [261.63, 329.63, 392.0], // C
        [220.0, 261.63, 329.63], // Am
      ],
      outdoor_breeze: [
        [196.0, 246.94, 293.66], // G
        [164.81, 196.0, 246.94], // Em
        [261.63, 329.63, 392.0], // C
        [293.66, 369.99, 440.0], // D
      ],
      tension_soft: [
        [220.0, 261.63, 329.63], // Am
        [196.0, 246.94, 293.66], // G
        [174.61, 220.0, 261.63], // F
        [164.81, 196.0, 246.94], // Em
      ],
    };

    const chords = progressions[trackId] || progressions.school_morning;
    this.stepIdx = 0;

    const playStep = () => {
      if (this.muted || !this.ctx || !this.bgmGain || this.ctx.state !== 'running') return;
      const chord = chords[this.stepIdx % chords.length];
      this.stepIdx += 1;
      const now = this.ctx.currentTime;

      chord.forEach((freq, idx) => {
        if (!this.ctx || !this.bgmGain) return;
        const osc = this.ctx.createOscillator();
        const noteGain = this.ctx.createGain();
        osc.type = idx === 0 ? 'sine' : 'triangle';
        osc.frequency.setValueAtTime(freq, now + idx * 0.12);

        noteGain.gain.setValueAtTime(0.0001, now + idx * 0.12);
        noteGain.gain.linearRampToValueAtTime(0.08 / (idx + 1), now + idx * 0.12 + 0.35);
        noteGain.gain.exponentialRampToValueAtTime(0.0001, now + idx * 0.12 + 2.3);

        osc.connect(noteGain);
        noteGain.connect(this.bgmGain);
        osc.start(now + idx * 0.12);
        osc.stop(now + idx * 0.12 + 2.4);
      });
    };

    this.loopTimer = window.setInterval(playStep, 2600);
    playStep();
  }
}

export const audioManager = new AudioManager();
