# Workspace

## Overview

pnpm workspace monorepo using TypeScript. Each package manages its own dependencies.

## Virtual Keyboard — Ultra Premium (Publish-Ready v4 — New UI)

### UI Redesign (v5 — UltraLayout)
Complete rebuild — two brand-new platform layouts:
- **`UltraLayout.tsx`** — Root layout switcher. Desktop vs Mobile Landscape (< 1024px wide AND < 500px tall).
- **Desktop "Command Center"**:
  - Glass floating top navbar: logo, quick mode pills (10 modes + More), live stats, transport controls, volume popup (with presets), theme picker (with category filters + randomizer), command palette, analytics toggle, focus mode, pomodoro, mode badges (ghost/blind/daily), reset, shortcuts.
  - Permanent left icon rail (52px): category icons, click toggles to full 288px settings panel.
  - Center: InteractionArea + Keyboard (unchanged).
  - Right: Optional AnalyticsDashboard panel (290px).
  - Bottom status bar: live WPM/CPM/ACC/ERR/TIME, typing mode name, recording/playing status, badges, network indicator.
  - Sidebar footer: XP progress bar, streak/best-wpm/keystrokes mini stats, connection + recording status.
- **Mobile Landscape "Command Strip"** (NEW — different from before):
  - LEFT vertical control strip (44px) — not a top bar: logo, live WPM, accuracy, streak, mode cycle shuffle, record/play, volume, focus, reset, settings gear at bottom.
  - Right: slim mode pill bar + InteractionArea + Keyboard.
  - Stats tap-to-open modal overlay.
  - Settings: full-screen panel slides from RIGHT (not bottom sheet).
- **`SettingsPanel.tsx`** — All 12 tabs fully accessible (Typing, Audio, FX/EQ, Visual, Keys, Musical, Interface, A11y, Performance, Presets, Recordings, Achievements). Now accepts `initialTab` prop.
- Deleted: `AppLayout.tsx`, `NewLayout.tsx`
- Keyboard and InteractionArea remain completely unchanged.

### Backend
- PostgreSQL tables: `presets`, `recordings` — pushed via `pnpm db:push`
- API: `/api/presets`, `/api/recordings` — CRUD endpoints fully connected to frontend

## Virtual Keyboard — Ultra Premium (Publish-Ready v2)

**Artifact**: `artifacts/virtual-keyboard` | Port: 23537 (BASE_PATH=/)
**Blueprint**: `attached_assets/FINAL_COMPLETE_BLUEPRINT_1773561325102.txt`
**Store persist key**: `vk-settings-v9`
**PWA Manifest**: `public/manifest.webmanifest` (installable, orientation: landscape)

### NEW: 117 Customization & Performance Features (v9)
Added in the latest session:
- **4 new Settings tabs**: Style, FX, Musical, Platform (13 tabs total)
- **Key Shape** (5 shapes: rounded/square/pill/sharp/gem) — applied live to all keys
- **Key Press Effects** (8 effects: ripple/bounce/scale/pop/glow/wobble/shockwave/none) — with CSS animations
- **Key Border Style** (solid/glow/double/none), **Key Label Style** (key/note/finger/chord/none)
- **Key Shimmer**, **Key 3D Depth/Perspective**, **Key Spacing**, **Shadow Intensity**
- **RGB Fine-Tuning**: Brightness, Saturation, Animation Speed sliders
- **Background Fine-Tuning**: Opacity, Speed, Blur, Particle Density/Speed
- **Key Glow**: Spread & Blur sliders
- **Custom Colors**: Accent + Background color pickers with hex preview
- **Gradient Style**: radial/linear-h/linear-v/diagonal/none
- **3-Band EQ**: Bass, Mid, Treble (±12dB), Stereo Width, Delay Time/Feedback, Reverb Amount/Room Size
- **Envelope**: Attack, Release, Note Duration multiplier
- **Polyphony Limit** (1-16 voices), **Velocity Sensitivity**, **Latency Compensation**
- **Waveform Type** (sine/square/sawtooth/triangle), **Metronome Sound** (5 types), **Metronome Accent**
- **Error/Success Sounds**, **Ambient Volume**, **Note Overlap Behavior** (stop/overlap/fade)
- **Chord/Arpeggio/Sustain/Glide/Drone/Scale Lock modes**, **Chord Voicing**, **Stereo Panning**
- **Difficulty Level** (beginner/intermediate/expert/master), **Word Pool Size**, **Auto-Advance Lesson**
- **Break Reminder**, **Typing Line Height/Letter Spacing**, **Keyboard Alignment**
- **Progress Bar Style** (line/ring/dots/none), **Stats Visibility Toggles** (WPM/CPM/Accuracy/Errors/Timer)
- **Note Visualizer Style** (bubbles/sparks/notes/rings/lines/petals) + Speed/Density
- **WPM Chart Style** (line/bar/area/dots) + Points count
- **Achievement Position/Duration/Sound**, **Heatmap Opacity/Decay**, **Stats Columns** (1 or 2)
- **Multi-Profile** (1-3), **Session History Length**, **Auto-Save Session**, **Prev Session Comparison**
- **Dyslexia Font**, **Large Text Mode**, **Color Blind Mode** (deut/prot/trit), **Blind Mode**
- **Mirror Keyboard**, **Finger Guide**, **Show Keyboard Shortcuts**
- **FPS Target** (max/60/30), **Adaptive Quality**, **GPU Acceleration**, **CSS Containment**
- **Audio Buffer Size**, **Audio Suspend on Idle + Delay**, **RAF Throttling**, **Debounce Delay**
- **Touch Optimization**, **Haptic Feedback**, **Swipe Navigation**, **Pinch Zoom**
- **Page Visibility Pause**, **Battery Optimization**, **Wake Lock**, **Network Adaptive**, **Offline Mode**
- **FPS Counter overlay**, **Memory Usage overlay** (live DOM injection)
- **Randomize Theme/RGB** buttons, **Export Style JSON**, **Share Score** (clipboard)
- **Reset Visual/Audio/Typing** (granular resets)
- **Platform hook** (`use-platform.ts`): real page-visibility events, audio-idle events, Wake Lock API, Battery API CSS class, haptic vibration, FPS/memory overlay
- **CSS animations**: `key-bounce`, `key-pop`, `key-wobble`, `key-scale`, `key-shockwave`, `key-shimmer`
- **Battery-saver CSS class** strips all animations on low battery, `large-text-mode` class increases font sizes

### Features
- **23+ Professional Instruments**: Piano (A-Z), Guitar (1-0), Drums (F1-F12), Flute (symbols), Bass (Space), Piano Chord (Enter), Synth (Arrows), Pads (Ctrl/Alt), Percussion (Numpad), Violin (CapsLock), Trumpet (Tab), Organ (Delete), Saxophone (Insert), Harpsichord (Home), Electric Bass (End), Accordion (PageUp), French Horn (PageDown), Vocoder (PrintScreen), Glockenspiel (ScrollLock), Theremin (Pause), Acoustic Guitar (NumLock), Vibraphone (Windows)
- **Full Web Audio Effects Chain**: Reverb (Convolver), Delay (with feedback), Chorus (LFO-driven), Distortion (WaveShaperNode), all wired to `noteBus` → `masterGain` → `compressor` → destination
- **46 Sound Categories**: Realistic, Lo-fi, Ambient, Electronic/Synth, Meditation, Game/Arcade, Jazz, Classical, Orchestral, Cinematic, Horror/Dark, ASMR, Hip-Hop/Trap, Bass, Futuristic, Chill, World Music, Steampunk, Comedy, Nature, Experimental, IDM/Glitch, Vocal, Latin, etc. — each applies unique ADSR/filter/gain/detune modifiers
- **Metronome**: Web Audio precise click at 40-240 BPM (downbeat + upbeat tones), shown live in TopBar
- **26 Typing Practice Modes**: Free, Lesson (10 levels), Word (200+ pool), Sentence, Paragraph, Numbers/Symbols, Custom, Timed, Sprint (countdown burst), Quotes, Code, Poetry, Tongue Twisters, Movies, Programming Terms, Science, Fun Facts, History, Geography, Space, Mythology, Zen, Nature, Sports, Food, Music Theory
- **15 Themes**: Aurora, Midnight, Neon, Ocean, Forest, Sunset, Rose, Matrix, Minimal, Cyberpunk, Blood Moon, Arctic, Golden, Deep Space, Coral Reef
- **18 RGB Lighting Modes**: Wave, Breathing, Rainbow, Static Rainbow, Aurora, Candy, Fire, Ice, Plasma, Sunset, Neon Pulse, Lava Lamp, Galaxy, Typhoon, Starlight, Disco, Thunder, Reactive, Solid
- **10 Background Effects**: None, Matrix Rain, Aurora, Particles, Nebula, Cyber Grid, Starfield, Fireworks, Snow, Bubbles
- **Focus Mode**: Dims TopBar and keyboard for pure typing immersion
- **Note Visualiser**: Floating musical notes fly up from each key press (canvas-driven)
- **WPM Sparkline**: Live WPM trend chart in TopBar with area fill and dot
- **Cursor Styles**: Line (blinking), Block (filled), Underscore
- **Typing Fonts**: Mono (JetBrains), Sans (Chakra Petch), Retro (Courier)
- **Confetti Mode**: Burst on achievements/level-up
- **Auto-Reset**: Auto-restarts session on completion
- **10 Structured Lessons** with lesson selector (L1-L10) in Settings > Typing
- **RGB Wave Animation**: All keys same phase, cycling 7 colors over 4s (RAF-based)
- **Rainbow Mode**: Each key press advances rainbow color independently
- **Glass Transparent Keyboard Design**: Glassmorphism with backdrop-blur, instrument color accent bars, glow on press
- **Recording & Replay**: Record key events with timestamps, playback at variable speeds, export JSON
- **Live Stats**: WPM, CPM, Accuracy, Errors, Time in TopBar; BPM shown when metronome active
- **Settings Drawer**: 5 tabs — Visual, Audio (with effects chain), Typing (mode + lesson selector), Accessibility, Instrument Map

### Platform & Performance Fixes (v2)
- **PWA Manifest** (`public/manifest.webmanifest`) — installable on all platforms, landscape orientation locked
- **AudioContext resume** — `audioEngine.resume()` called on `visibilitychange`, `focus` events; prevents muted audio after tab switch on iOS/Android
- **Stuck key fix** — window `blur` releases all active keys + calls `audioEngine.stopAll()`
- **Touch slide-to-play** — keyboard container `onPointerMove` + `elementFromPoint` + `data-key-id` attribute handles iOS touch-drag across keys (where individual `onPointerEnter` doesn't fire for touch)
- **Touch slide on mouse too** — `onPointerEnter` with `e.buttons > 0` for mouse drag
- **CSS toggle bug fixed** — `hsl(268 85% 60% / 0.85)` (was invalid comma syntax)
- **Recording fix** — `startRecording` stops playback first (no concurrent play+record)
- **`dvh` layout** — `body`, `#root`, Workspace use `100dvh` / `flex-1` for correct height on mobile browsers with dynamic address bar
- **Safe area insets** — `env(safe-area-inset-*)` on body for iPhone notch/home-bar
- **`overscroll-behavior: none`** — prevents rubber-band scroll on iOS
- **GPU containment** — `.keyboard-frame { contain: layout style; isolation: isolate }`, keys have `backface-visibility: hidden`, drawer has `will-change: transform`
- **Reduced backdrop-filter on mobile** — `blur(8px)` on mobile vs `blur(14-20px)` on desktop
- **useMobileLandscape** — uses `screen.orientation` API for faster orientation detection
- **Vite build optimization** — `target: ['es2017', 'safari13']`, `manualChunks` for react/framer/zustand/lucide, `optimizeDeps.include`
- **`-webkit-tap-highlight-color: transparent`** — removes blue flash on mobile tap
- **Font preconnect** — restored Google Fonts preconnect in HTML (fonts loaded via CSS `@import`)
- **Portrait screen** — fixed `min-h-screen` → `flex-1` for correct `dvh` fill
- **Tablet portrait CSS** — iPad in portrait now shows usable keyboard with adjusted padding
- **Large screen CSS** — keys taller on 1440px+ screens
- **Retina sharpening** — `border-width: 0.5px` on high-DPI displays
- **`prefers-reduced-motion`** — comprehensive coverage including `rec-indicator`, `session-complete-item`

### Key Files
- `src/lib/audio.ts` — Full Web Audio synthesizer + effects chain + metronome + category modifiers
- `src/store/index.ts` — Zustand store with persist; all 46 categories, 200+ word pool, 10 lessons
- `src/components/keyboard/Keyboard.tsx` — RAF animation, event handlers, audio init sync
- `src/components/keyboard/Key.tsx` — Per-key visual (glow, rainbow, instrument color bar)
- `src/components/keyboard/layout.ts` — Full PC keyboard layout with instrument class assignments
- `src/components/ui/TopBar.tsx` — Stats bar with live BPM display
- `src/components/ui/SettingsDrawer.tsx` — 5-tab settings panel with lesson selector
- `src/components/ui/InteractionArea.tsx` — All 8 typing mode renderers
- `src/components/ui/TransportDock.tsx` — Recording/playback controls

## Stack

- **Monorepo tool**: pnpm workspaces
- **Node.js version**: 24
- **Package manager**: pnpm
- **TypeScript version**: 5.9
- **API framework**: Express 5
- **Database**: PostgreSQL + Drizzle ORM
- **Validation**: Zod (`zod/v4`), `drizzle-zod`
- **API codegen**: Orval (from OpenAPI spec)
- **Build**: esbuild (CJS bundle)

## Structure

```text
artifacts-monorepo/
├── artifacts/              # Deployable applications
│   └── api-server/         # Express API server
├── lib/                    # Shared libraries
│   ├── api-spec/           # OpenAPI spec + Orval codegen config
│   ├── api-client-react/   # Generated React Query hooks
│   ├── api-zod/            # Generated Zod schemas from OpenAPI
│   └── db/                 # Drizzle ORM schema + DB connection
├── scripts/                # Utility scripts (single workspace package)
│   └── src/                # Individual .ts scripts, run via `pnpm --filter @workspace/scripts run <script>`
├── pnpm-workspace.yaml     # pnpm workspace (artifacts/*, lib/*, lib/integrations/*, scripts)
├── tsconfig.base.json      # Shared TS options (composite, bundler resolution, es2022)
├── tsconfig.json           # Root TS project references
└── package.json            # Root package with hoisted devDeps
```

## TypeScript & Composite Projects

Every package extends `tsconfig.base.json` which sets `composite: true`. The root `tsconfig.json` lists all packages as project references. This means:

- **Always typecheck from the root** — run `pnpm run typecheck` (which runs `tsc --build --emitDeclarationOnly`). This builds the full dependency graph so that cross-package imports resolve correctly. Running `tsc` inside a single package will fail if its dependencies haven't been built yet.
- **`emitDeclarationOnly`** — we only emit `.d.ts` files during typecheck; actual JS bundling is handled by esbuild/tsx/vite...etc, not `tsc`.
- **Project references** — when package A depends on package B, A's `tsconfig.json` must list B in its `references` array. `tsc --build` uses this to determine build order and skip up-to-date packages.

## Root Scripts

- `pnpm run build` — runs `typecheck` first, then recursively runs `build` in all packages that define it
- `pnpm run typecheck` — runs `tsc --build --emitDeclarationOnly` using project references

## Packages

### `artifacts/api-server` (`@workspace/api-server`)

Express 5 API server. Routes live in `src/routes/` and use `@workspace/api-zod` for request and response validation and `@workspace/db` for persistence.

- Entry: `src/index.ts` — reads `PORT`, starts Express
- App setup: `src/app.ts` — mounts CORS, JSON/urlencoded parsing, routes at `/api`
- Routes: `src/routes/index.ts` mounts sub-routers; `src/routes/health.ts` exposes `GET /health` (full path: `/api/health`)
- Depends on: `@workspace/db`, `@workspace/api-zod`
- `pnpm --filter @workspace/api-server run dev` — run the dev server
- `pnpm --filter @workspace/api-server run build` — production esbuild bundle (`dist/index.cjs`)
- Build bundles an allowlist of deps (express, cors, pg, drizzle-orm, zod, etc.) and externalizes the rest

### `lib/db` (`@workspace/db`)

Database layer using Drizzle ORM with PostgreSQL. Exports a Drizzle client instance and schema models.

- `src/index.ts` — creates a `Pool` + Drizzle instance, exports schema
- `src/schema/index.ts` — barrel re-export of all models
- `src/schema/<modelname>.ts` — table definitions with `drizzle-zod` insert schemas (no models definitions exist right now)
- `drizzle.config.ts` — Drizzle Kit config (requires `DATABASE_URL`, automatically provided by Replit)
- Exports: `.` (pool, db, schema), `./schema` (schema only)

Production migrations are handled by Replit when publishing. In development, we just use `pnpm --filter @workspace/db run push`, and we fallback to `pnpm --filter @workspace/db run push-force`.

### `lib/api-spec` (`@workspace/api-spec`)

Owns the OpenAPI 3.1 spec (`openapi.yaml`) and the Orval config (`orval.config.ts`). Running codegen produces output into two sibling packages:

1. `lib/api-client-react/src/generated/` — React Query hooks + fetch client
2. `lib/api-zod/src/generated/` — Zod schemas

Run codegen: `pnpm --filter @workspace/api-spec run codegen`

### `lib/api-zod` (`@workspace/api-zod`)

Generated Zod schemas from the OpenAPI spec (e.g. `HealthCheckResponse`). Used by `api-server` for response validation.

### `lib/api-client-react` (`@workspace/api-client-react`)

Generated React Query hooks and fetch client from the OpenAPI spec (e.g. `useHealthCheck`, `healthCheck`).

### `scripts` (`@workspace/scripts`)

Utility scripts package. Each script is a `.ts` file in `src/` with a corresponding npm script in `package.json`. Run scripts via `pnpm --filter @workspace/scripts run <script>`. Scripts can import any workspace package (e.g., `@workspace/db`) by adding it as a dependency in `scripts/package.json`.
