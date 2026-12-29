# HELLGATE: SHENZHEN

A real-time 3D browser action-game prototype using Three.js. The intended game combines third-person and first-person gameplay. 2.5D, side-scrolling and top-down substitutes are out of scope.

## Product direction
- Surface: a frozen, overrun contemporary Shenzhen. Chapter 1 is based on Kexing Science Park and Kexing Station, preserving modern buildings and infrastructure while showing abandonment, damage and infernal infestation.
- Underground: survivor-developed HELLTECH, combining human industrial engineering with infernal energy, minerals and demon biological materials. Advanced, but functional and mechanically credible; avoid generic cyberpunk.
- Contemporary mainland Chinese character design.
- Classes: Shieldbearer (执盾人), Nailgun Hunter (钉枪手), Arcane Engineer (引雷人).

## Current prototype
V0.4 is the current local greybox prototype. It is not production art and has not passed browser runtime acceptance. The scene is an approximate Kexing-inspired block, not a surveyed reconstruction.

## Controls
- WASD move; mouse look/aim; left click fire after pointer lock.
- V toggles third/first person; Shift sprint; Space jump.
- E interaction placeholder; Escape releases pointer lock.

## Run
Serve over HTTP (ES modules do not reliably work from file://):
```bash
python3 -m http.server 8000
```
Open http://localhost:8000/prototype/ in a desktop browser with WebGL.

The current prototype imports Three.js 0.160.0 from jsDelivr CDN. Local vendoring/bundling is a next task.

## Validation
Static source checks and JavaScript syntax checks are not browser gameplay tests. Browser rendering, Pointer Lock, collision feel, combat and performance remain unverified.

## Next milestones
1. Commit prototype source and test harness.
2. Replace CDN dependency with a local Vite/Three.js bundle.
3. Browser smoke tests for startup, camera modes, movement, collision and combat.
4. Expand Kexing Science Park/Kexing Station greybox and enemy combat loop.
5. Produce approved concept art, then production GLB assets and animation.
