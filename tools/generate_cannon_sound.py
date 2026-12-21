#!/usr/bin/env python3
"""
generate_cannon_sound.py -- bruit de tir du canon orbital industriel (OGG Vorbis, mono, 44,1 kHz).

Chronologie (calée sur l'animation : tir, recul, retour en batterie, porte de culasse) :
  0.00 s  décharge des condensateurs (zap descendant + crépitement)
  0.00 s  détonation : craquement + souffle + grosse basse saturée
  0.03 s  résonance métallique du tube et du frein de bouche
  0.05 s  souffle du frein de bouche (bruit filtré qui s'assombrit)
  0.28 s  "clonk" du recul en fin de course
  0.90 s  retour en batterie hydraulique (servo + hum)
  2.35 s  verrouillage (clac) + évent vapeur

Usage :  pip install numpy scipy soundfile
         python3 generate_cannon_sound.py [--out orbital-cannon-fire.ogg] [--seed 42]
Tous les réglages (durées, niveaux, fréquences) sont en clair dans le script.
"""

import argparse

import numpy as np
import soundfile as sf
from scipy import signal

SR = 44100
DURATION = 4.2


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="orbital-cannon-fire.ogg")
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--peak-db", type=float, default=-1.0, help="niveau crête final (dBFS)")
    args = ap.parse_args()

    rng = np.random.default_rng(args.seed)
    n = int(SR * DURATION)
    t = np.arange(n) / SR

    # ------------------------------------------------------------- outils ---
    def env(start, tau, attack=0.002):
        """Enveloppe : attaque rapide puis décroissance exponentielle."""
        e = np.zeros(n)
        m = t >= start
        x = t[m] - start
        e[m] = (1 - np.exp(-x / attack)) * np.exp(-x / tau)
        return e

    def bump(start, end):
        """Cloche en cosinus surélevé entre start et end."""
        e = np.zeros(n)
        m = (t >= start) & (t <= end)
        e[m] = 0.5 - 0.5 * np.cos(2 * np.pi * (t[m] - start) / (end - start))
        return e

    def noise():
        return rng.standard_normal(n)

    def filt(x, kind, fc, order=4):
        sos = signal.butter(order, fc, btype=kind, fs=SR, output="sos")
        return signal.sosfilt(sos, x)

    def sweep_lowpass(x, f0, f1, t0, t1, blocks=80):
        """Passe-bas dont la coupure glisse de f0 à f1 entre t0 et t1."""
        out = np.zeros_like(x)
        edges = np.linspace(0, n, blocks + 1).astype(int)
        zi = None
        for i in range(blocks):
            a, b = edges[i], edges[i + 1]
            tc = np.clip((t[a] - t0) / (t1 - t0), 0, 1)
            fc = f0 * (f1 / f0) ** tc
            sos = signal.butter(2, min(fc, SR / 2 - 100), btype="low", fs=SR, output="sos")
            if zi is None:
                zi = np.zeros((sos.shape[0], 2))
            out[a:b], zi = signal.sosfilt(sos, x[a:b], zi=zi)
        return out

    # ---------------------------------------------------------- détonation ---
    f_boom = 30 + 95 * np.exp(-t / 0.11)                       # 125 Hz -> 30 Hz
    boom = np.sin(2 * np.pi * np.cumsum(f_boom) / SR) * env(0.0, 0.42, 0.001)
    boom = np.tanh(2.6 * boom)                                  # saturation = impact
    sub = np.sin(2 * np.pi * 38 * t) * env(0.0, 0.75, 0.004) * 0.55
    crack = filt(noise(), "high", 1800) * env(0.0, 0.012, 0.0004)
    blast = filt(noise(), "band", [110, 1600]) * env(0.0, 0.16, 0.001)
    detonation = 0.95 * boom + sub + 0.85 * crack + 0.75 * blast

    # ----------------------------------------- décharge électromagnétique ---
    f_zap = 280 + 3600 * np.exp(-t / 0.05)
    ph = 2 * np.pi * np.cumsum(f_zap) / SR
    zap = np.sin(ph + 3.5 * np.sin(2 * np.pi * 170 * t)) * env(0.0, 0.09, 0.0006) * 0.32
    impulses = (rng.random(n) < 0.0016) * rng.choice([-1.0, 1.0], n) * (t < 0.38)
    crackle = filt(impulses, "high", 900) * env(0.0, 0.18, 0.001) * 5.0
    discharge = zap + 0.5 * crackle

    # ----------------------------------------------- résonance métallique ---
    ring = np.zeros(n)
    for f, a, tau in [(431, 0.10, 0.55), (877, 0.085, 0.45), (1393, 0.06, 0.35),
                      (2114, 0.05, 0.25), (3380, 0.035, 0.18)]:
        f *= 1 + rng.uniform(-0.01, 0.01)
        ring += a * np.sin(2 * np.pi * f * t + rng.uniform(0, 6.28)) * env(0.03, tau, 0.001)

    # ----------------------------------------------- souffle frein de bouche ---
    whoosh = sweep_lowpass(noise(), 6000, 260, 0.05, 1.7) * env(0.05, 0.55, 0.01) * 0.55

    # ------------------------------------------------------- clonk de recul ---
    clonk = (np.sin(2 * np.pi * 85 * t) * env(0.28, 0.08, 0.001) * 0.45
             + filt(noise(), "low", 900) * env(0.28, 0.04, 0.0008) * 0.5)

    # ------------------------------------------------ retour hydraulique ---
    saw = signal.sawtooth(2 * np.pi * np.cumsum(140 + 50 * np.clip((t - 0.9) / 1.4, 0, 1)) / SR)
    servo_tone = filt(saw, "low", 520) * bump(0.9, 2.3) * 0.10
    servo_hiss = filt(noise(), "band", [1200, 2800]) * bump(0.9, 2.3) * 0.16
    hum = np.sin(2 * np.pi * 120 * t) * bump(0.85, 2.35) * 0.05
    hydraulics = servo_tone + servo_hiss + hum

    # ------------------------------------------- verrouillage + évent vapeur ---
    latch = np.zeros(n)
    for f, a, tau in [(1820, 0.20, 0.05), (2640, 0.14, 0.04), (910, 0.15, 0.07)]:
        latch += a * np.sin(2 * np.pi * f * t) * env(2.35, tau, 0.0005)
    latch += np.sin(2 * np.pi * 70 * t) * env(2.35, 0.06, 0.001) * 0.35
    latch += filt(noise(), "band", [600, 4000]) * env(2.35, 0.02, 0.0004) * 0.35
    vent = sweep_lowpass(filt(noise(), "high", 2000), 7500, 2500, 2.4, 3.9) * env(2.45, 0.7, 0.06) * 0.12

    mix = detonation + discharge + ring + whoosh + clonk + hydraulics + latch + vent

    # ---------------------------------------------------------- réverbération ---
    ir_len = int(SR * 1.8)
    ti = np.arange(ir_len) / SR
    ir = rng.standard_normal(ir_len) * np.exp(-ti / 0.32)
    for d, g in [(0.011, 0.9), (0.023, 0.7), (0.037, 0.55), (0.061, 0.4)]:   # premières réflexions
        ir[int(d * SR)] += g * 3
    ir = signal.sosfilt(signal.butter(2, 4200, btype="low", fs=SR, output="sos"), ir)
    ir /= np.sqrt(np.sum(ir ** 2))
    wet = signal.fftconvolve(mix, ir)[:n]
    y = 0.80 * mix + 0.34 * wet

    # --------------------------------------------------- finition / niveaux ---
    y = filt(y, "high", 22, order=2)                      # enlève le continu
    y = np.tanh(0.9 * y) / np.tanh(0.9)                   # limiteur doux
    fade_in = np.clip(t / 0.002, 0, 1)
    fade_out = np.clip((DURATION - t) / 0.25, 0, 1)
    y *= fade_in * fade_out
    y *= 10 ** (args.peak_db / 20) / np.max(np.abs(y))

    sf.write(args.out, y.astype(np.float32), SR, format="OGG", subtype="VORBIS")

    rms = 20 * np.log10(np.sqrt(np.mean(y ** 2)))
    print(f"écrit {args.out} : {DURATION:.1f} s, mono, {SR} Hz, crête {args.peak_db:.1f} dBFS, RMS {rms:.1f} dBFS")


if __name__ == "__main__":
    main()
