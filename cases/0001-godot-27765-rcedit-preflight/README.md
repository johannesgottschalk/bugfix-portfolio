# Godot 3.x – rcedit preflight & error surfacing

**Summary.** Windows export on Linux/Windows could silently fail to apply icon/PE metadata when `rcedit` was missing or errored. This case adds preflight checks and exposes exit code/stderr to the user.

## Root cause
The export step did not consistently capture/propagate `rcedit` failures (esp. via Wine), so users got default icon without actionable logs.

## Fix
- Preflight: warn when Windows Application fields are set but `rcedit` is not configured.
- Capture exit code & stderr; show clear warning/error in editor/CLI.
- Keep export proceeding when safe (no runtime impact).

## Reproduction
See `repro/steps.md`.

## Upstream
- Issue: https://github.com/godotengine/godot/issues/27765
- PR: https://github.com/godotengine/godot/pull/109498
