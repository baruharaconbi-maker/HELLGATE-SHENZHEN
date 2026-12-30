# Project status — CH01 C Tower Whitebox

## 2026-12-29 iteration evidence
- Added `prototype/index.html` to the private GitHub repository. Commit: `20fd8ddba84289934ba15fe7fc21646e68822b47`.
- Added a real-time Three.js 3D scene with a contemporary office tower shell, entry lobby, elevator prop, second-floor office/meeting-room layout, courtyard, station forecourt, player capsule, HELLTECH heavy weapon, first/third-person camera toggle, movement/sprint/jump, hitscan firing, reload, melee, enemy chase/contact damage, objective states, and a scripted breach/fall beat.
- Follow-up source correction committed: office-floor gravity height and open central station threshold. Commit: `fd5f39049e99a8f03d1a4319104eedd58abb087c`.
- Source is now present in GitHub; this resolves the prior missing `prototype/index.html` repository path.

## Validation boundaries
- No browser/WebGL runtime was available in this execution, so browser playability is NOT verified.
- No automated browser test, full playthrough, enemy navigation test, or performance test has been run.
- The current implementation is an early programmable greybox. Elevator is currently a timed interaction/position shift, not a physically simulated elevator ride. The breach/fall is scripted. Enemy behavior is basic chase/contact damage, not four distinct polished AI archetypes. Boss logic and class-specific abilities remain incomplete.
- Scene dimensions are gameplay placeholders, not measured Kexing C Tower reconstruction.
- This is not L2.5 art acceptance and contains no production GLB assets.

## Next highest-priority work
1. Run browser smoke test and fix runtime errors.
2. Replace timed elevator and scripted fall with robust trigger/collision sequences.
3. Implement distinct crawler, pouncer, ambusher and heavy charger behaviors.
4. Add boss state machine, health UI, weakpoint and win/lose/restart.
5. Add class selector and differentiated Shieldbearer/Nailgun Hunter/Arcane Engineer abilities.
6. Connect the full route through station threshold and verify a 5–10 minute playthrough.


## Browser acceptance harness added — 2026-12-29
- Added Playwright + Chromium WebGL smoke-test infrastructure:
  - `package.json` with `test:browser`
  - `playwright.config.js`
  - `tests/whitebox.spec.js`
  - `.github/workflows/browser-smoke.yml` (push / PR / manual workflow)
- Tests check page boot, intro/start transition, visible canvas, WebGL context, uncaught page errors, HUD, and input handlers.
- This is a test harness committed to GitHub, NOT a passing browser test. CI has not yet been observed running; do not mark browser acceptance passed until a workflow run is inspected.
- Commits: `6b47592`, `3f71065`, `f2fddc7`, `0c5a19d`.


## Browser acceptance harness added — 2026-12-29
- Added Playwright + Chromium WebGL smoke-test infrastructure:
  - `package.json` with `test:browser`
  - `playwright.config.js`
  - `tests/whitebox.spec.js`
  - `.github/workflows/browser-smoke.yml` (push / PR / manual workflow)
- Tests check page boot, intro/start transition, visible canvas, WebGL context, uncaught page errors, HUD, and input handlers.
- This is a test harness committed to GitHub, NOT a passing browser test. CI has not yet been observed running; do not mark browser acceptance passed until a workflow run is inspected.
- Commits: `6b47592`, `3f71065`, `f2fddc7`, `0c5a19d`.

## 2026-12-29 — route blocker fixes
- Source commit: 7d3820ce43c8c4f15d3545a5aab193ff755f8d33
- Opened lobby entrance, aligned initial heading, gated lift interaction by proximity, placed lift exit on office deck, removed E-key boss/exit bypass, gated boss completion until spawn and death, required station threshold crossing, corrected third-person camera heading/pitch.
- 11 source replacement assertions passed; not a JavaScript syntax or browser test. Browser acceptance remains pending. Space connector unavailable in this run. Elevator remains scripted; meeting room access and combat collision require further testing.

## 2026-12-29 — combat collision pass
- Source commit `93ffa3f7b682d5cf393e04e82705b862704daba7`: obstacle-aware hitscan/melee, enemy collision checks, office spawn clearance, first-person body hiding, player yaw and station label correction.
- Five source readback assertions: 5/5. Browser acceptance not verified; Space connector unavailable. Enemy navigation remains simple and may stall against walls. Next: navigation, lift and breach continuity, boss and class mechanics.

## 2026-12-29 — office clearance and steering
- Source commit `24e2e77df517d1c8c68abdb684a97f751a8dddac`: moved enemy spawns away from meeting table, aligned office floor to deck top (4.375m), added local alternate-angle steering, suppressed repeated action key events and stopped movement after completion.
- Eight replacement assertions and JavaScript function-body compilation passed. Previous source commit 93ffa3f browser smoke CI run 52569115767 completed successfully; this is not a full playthrough or verification of the new commit.
- Space connector unavailable in current tool set. Local steering is not full pathfinding; lift/breach remain scripted. Next: continuous lift and breach, boss and class mechanics.

## 2026-12-29 — continuous traversal pass
- Source commit `10000e0c434b37632868535af7517e914ee8feda`: frame-driven lift, upper landing bridge, central removable window and gravity-driven breach sequence. Movement locked during scripted traversal.
- Ten exact replacement checks and JavaScript function-body compilation passed. Prior CI: [{"id":52581267912,"status":"completed","conclusion":"success"}]. New CI: [{"id":52601513185,"status":"queued","conclusion":null}]. No full playthrough or local WebGL test performed.
- Space connector unavailable; recent commit listing not verified. Geometry and collision continuity still require browser testing; scripted fall is not a physical enemy impact. Next: traversal regression tests, boss and class mechanics.

## 2026-12-29 — traversal bounds and combat cadence
- Source commit `f47f5a48fe46c1884c7fa58a822605c4805549f7`: constrain upper-floor movement to landing/deck, bound ground movement, raycast third-person camera against obstacles, enforce shot/melee cooldowns and disable attacks during scripted traversal or after victory.
- Six exact replacement checks and JavaScript function-body compilation passed. No local browser or full playthrough test. Space connector and recent commit listing unavailable. Prior CI: [{"id":52601513185,"status":"completed","conclusion":"success"}]. Next: boss telegraph and class mechanics; verify traversal and camera in browser.


## 2026-12-29 — boss attack cycle
- Source commit `50017ac21fb54fe22e3d959cc39cf5401a18cd51`: approach, 1.1s windup with scale and toast telegraph, 4.5m radius damage, 1.6s recovery; removes boss contact damage. Parameters provisional.
- Four exact replacement checks and JavaScript function-body compilation, including repository readback, passed. Prior commit f47f5a4 Chromium smoke run 52612385194 passed. Current CI: [{"id":52623667921,"status":"queued","conclusion":null}]. No full playthrough. Space connector unavailable; recent commit list not independently retrieved. Next: boss HUD, class abilities and traversal regression.


## 2026-12-29 — boss HUD
- Source commit `4bbd60f9162cdf53a1cdf7397690386f64f66fac`: live boss health bar, numeric health and attack phase, hidden outside boss encounter.
- Six exact replacement assertions and JavaScript function-body compilation before and after commit passed. Prior CI run 52623667921 completed successfully. New CI: [{"id":52642448258,"status":"queued","conclusion":null}]. No local browser or full playthrough. Space connector unavailable; recent commit list not retrieved. Next: class abilities and traversal regression.


## 2026-12-29 — selectable classes
- Source commit `11eb0246805887c6dd1d56490565b106dfce9e0d`: intro class selector, distinct magazine and damage parameters, Q skills (4s shield immunity, hunter instant refill, engineer obstacle-aware 6m pulse), 12s shared cooldown and HUD. Provisional greybox parameters; no distinct character assets.
- 12 exact replacement assertions and JavaScript function-body compilation before and after commit passed. Prior boss HUD Chromium smoke run 52642448258 completed successfully. New CI: [{"id":52659350166,"status":"queued","conclusion":null}]. No local browser or full playthrough. Recent commits independently retrieved; Space read/write tools unavailable. README remains stale. Next: class and traversal browser regression, enemy AI, full playthrough and tuning.


## 2026-12-30 — procedural environment and enemy AI iteration
- Source commit: 140cfb83479d86088edfbbbe5182b679f711e16e.
- Added code-built L2.5 environment dressing in `prototype/index.html`: office ceiling light strips, workstation monitors/cable trays, damaged ceiling panels, floor debris, attached infestation tendrils, mineralized sacs with restrained HELLTECH cores, courtyard planters and practical work lights. These are procedural Three.js meshes/materials, not external concept images or production assets.
- Replaced the single generic chase loop with distinct behavior states:
  - Crawler: approach / bite recovery.
  - Pouncer: telegraph / leap / recovery.
  - Meeting-room ambusher: hidden / stalk / strike / retreat.
  - Heavy target retains the boss windup / impact / recovery cycle.
- Wave 1/2 durability increased slightly; meeting-room encounter now spawns the ambusher archetype.
- This is an actual code iteration committed to main, but NOT a claim of finished enemy navigation, animation polish, L2.5 acceptance, or full playthrough.
- GitHub Actions runs triggered by this commit: browser smoke run 52664830072 and Pages deploy run 52664830040. At time of status update both were queued; results must be checked before calling them passed.
- Current known limitations: AI navigation is local steering rather than navmesh/pathfinding; enemy animation is procedural/static mesh motion only; no imported GLB assets; browser interaction and combat balance still require real playthrough.


## 2026-12-30｜V0.6 场景氛围制作迭代
- 本轮以项目 Space 当前执行基线为准，优先推进场景氛围工作包；没有等待旧参考资料。用户明确本阶段先完成场景、基本角色和怪物呈现，暂不要求战斗交互。
- 已修改 `prototype/index.html`，新增真实 Three.js 3D 场景构件：办公室吊顶喷淋/管线与桥架、破损吊顶板、工位桌椅/显示器、窗框竖梃、写字楼远景体块、湿地反射斑、污渍、损毁车辆、园区街道设施、地狱根系/矿化生长簇、灰烬粒子、低位雾效与局部实用灯光；调整色调映射、阴影和雾化。
- 角色与怪物：保留当前玩家角色和已生成敌人实体，并为怪物增加轻微待机运动；本轮未制作正式角色/怪物模型，不宣称正式资产。
- 代码提交：`c41c051337aaf57ad27b8a108b3dfe8464b4ed0a`（随后仓库自动工作流可能更新了状态提交；以对应文件历史为准）。
- GitHub Actions 浏览器冒烟与 Pages 部署已触发，初查状态为 queued；尚未取得通过结果。浏览器运行、视觉质量、帧率均未验收。
- 真实限制：无科兴科学园内部会议室及高新中站站厅的可靠测绘/完整影像时，相关不可见区域先采用明确标注的设计推演；不能伪称1:1实测复刻。当前构件是程序化场景资产，不是外部扫描模型或正式GLB。
- 下一步：根据 CI 实际失败日志修复构建/运行问题；再针对C座室内、庭院、园区道路和地铁站分别做独立空间构件与光照/材质层，补足角色与敌人可辨识轮廓，最终再做视觉验收。
