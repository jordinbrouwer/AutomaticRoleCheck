# Changelog
Written by the release pipeline from the commits; see `CONTRIBUTING.md`.

## [Unreleased](https://github.com/jordinbrouwer/AutomaticRoleCheck/compare/2.10.3...master)

## [2.10.3 (2026-12-29)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.10.3)

### Fixed
- Give the text in tooltips the same room above and below. ([5112d4a](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/5112d4aed8c72880cc918df84b398209eb61e7d2))

## [2.10.2 (2026-12-14)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.10.2)

### Fixed
- Your role is only set when it changes, so zoning in or out of an instance no longer spams the group with role messages. ([b6c1234](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/b6c123472f13dd8ec516d3c6ef2b882e7b3de5ee))

## [2.10.1 (2026-12-10)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.10.1)

### Fixed
- Group sign-ups are sent right away, also in combat or with a wait set, so they no longer silently fail. ([8b260be](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/8b260be9d07a8ec93753b346fcd8739dbe056a78))

## [2.10.0 (2026-12-04)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.10.0)

### Added
- /automaticrolecheck opens the options too, roles are left alone while the addon is off, and the code follows the same base as the other addons. ([8cd9e5c](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/8cd9e5c48f8c6cb99b1f4e8da1f1db9cdbb748c4))

### Fixed
- Role checks are accepted or skipped as set, the options window no longer takes your keyboard, and sounds, the minimap button and older clients behave. ([4e7051f](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/4e7051f6597581201692d22c5fcdd60bc036651c))

## [2.9.4 (2026-12-02)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.9.4)

### Fixed
- The options window grows back with its content when hidden boxes return, instead of keeping a smaller height with a scrollbar.

## [2.9.3 (2026-12-02)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.9.3)

### Fixed
- On WoW Forever your role comes from the talent tree with the most points, so a Protection Paladin is seen as a tank instead of damage. ([4111d54](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/4111d546f05f63a42d4a491cdccbe30230607652))

## [2.9.2 (2026-12-01)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.9.2)

### Fixed
- On classic clients without real specializations, your role comes from the talent tree with the most points. ([70ff899](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/70ff89931f9ea513d51307ec07e43bb1bb89d428))

## [2.9.1 (2026-12-01)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.9.1)

### Fixed
- On classic your spec comes from the talent tree with the most points, so My role no longer says a Protection Paladin's tank role is not their spec's role. ([25e13f7](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/25e13f737e7262e506bc069fc45246999a0317f7))

## [2.9.0 (2026-12-01)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.9.0)

### Added
- My role always sets your role in your group and in role polls, picking the role of your spec when you chose more than one; the Set in group switch is gone. ([962e41e](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/962e41e1bacc2b8df159a8b6589518623cdfc004))

### Fixed
- My role no longer lets you pick a role your class can't play, and marks roles that don't fit your spec. ([5a8b257](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/5a8b257ce26269591449804b10ae3b2827424b33))

## [2.8.0 (2026-12-01)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.8.0)

### Added
- A one-time message explains the sound that plays when something is accepted. ([5299899](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/52998998e043c926bf786fbfc116178f6102eba2))
- My role lets you switch on roles that are not recommended for your class. ([be2d890](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/be2d8902025d1db6b80fdf9349619d028cdfdd2b))

## [2.7.3 (2026-11-27)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.7.3)

### Fixed
- The header no longer cuts off the second line of its description when the window opens. ([cb56692](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/cb56692d1253f414e675ecc99bf91a1e138b9e46))

## [2.7.2 (2026-11-27)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.7.2)

### Fixed
- The game's ready-check sound plays again for ready checks, Dungeon ready, Group Finder invites and role checks the addon leaves to you. ([0ea5422](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/0ea542288767991035a01afbec3261a9f19792cb))
- With Set in group on, role polls pick the role you chose instead of the one from your spec. ([7b13eec](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/7b13eec7be69123253fafed62ec5dd48f9d1acdd))
- When I play a tank, healer or damage follows the roles you chose under My role, not your spec. ([6adfc2c](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/6adfc2c82920ecc5df4f73bf3218bc3ac3bf4f55))
- The header description goes on over more lines instead of ending with ..., and the header grows with it. ([da20a50](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/da20a50e285efafec1dcbbf747fdc1a51e800dc9))

## [2.7.1 (2026-11-26)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.7.1)

### Fixed
- Header text ends with ... and the window is no wider than its default width. ([23852d9](https://github.com/jordinbrouwer/AutomaticRoleCheck/commit/23852d986d304efd64e00511de82c768bc029c56))

## [2.7.0 (2026-11-25)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.7.0)

### Added
- Added a new options window of its own, opened with `/arc`: a header with the logo, a thin scroll bar, its own tooltips and a hint about `/arc help` at the bottom. The game's settings page now has a button that opens it.
- Added resizing of the options window: drag the grip in the bottom right corner to change its width and height, right-click the grip to go back to the default size. The size is remembered.
- Added accepting in combat: the popup waits and is accepted right after combat ends, and the minimap button shows that something is waiting.
- Added the "When it is accepted" table with In combat and Out of combat columns: accept for me, hide the popup, play a sound, choose the sound, and wait before accepting (out of combat only). With "Linked" the Out of combat column follows the In combat column.
- Added "What to accept" (role checks, role polls, group invites, group sign-ups) and "Only when" (when I play a tank, healer or damage, and where: everywhere, group or instance, or instance only).
- Added the "My role" box: switch Tank, Healer and Damage on or off for the Group Finder, "Follow spec" to set the role from your specialization, and "Set in group" to also set your role in your group.
- Added a "Minimap button" box: show the button, colour the check mark by status, lock the button in place, and choose what Left-click, Right-click, Shift + Left-click and Shift + Right-click do.
- Added a "Reset" link to most option boxes that puts the settings of that box back to their defaults (click it twice).
- Added `/arc help`, which shows the commands as keys in a message that stays until you click it.
- Added a new logo, used for the addon icon, the options window, the messages and the minimap button.

### Changed
- Changed `/arc` to open the options window instead of listing the commands.
- Changed all messages to show as toasts at the top of the screen instead of lines in chat.
- Changed the minimap button: the check mark of the logo is green when the addon is on, red when it is off and amber while something waits for combat to end, and its tooltip lists the clicks as you set them.
- Changed what happens by default out of combat: the game's popup is hidden while it is accepted, and the Ready check sound plays when it has been accepted.
- Changed sounds: while the addon is on, the game's own ready-check sound is muted (also for normal ready checks), so only the sound you chose plays.
- Changed the code layout into separate folders for core, window, texts and pictures.

### Removed
- Removed `/arc options`; use `/arc` to open the options window.

## [2.6.0 (2026-10-07)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.6.0)

### Added
- Added auto-accept support for the role poll popup.
- Added WoW Forever compatibility via interface version `16001`.

### Changed
- Updated specialization role detection to use `C_SpecializationInfo` on newer clients.
- Updated release and CurseForge publish scripts to handle multiple TOC files.

## [2.5.0 (2026-07-28)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.5.0)

### Added
- Added CurseForge publish step to CD so tagged releases upload automatically.

### Changed
- Updated the default name of the release.
- Bumped version due to new patch.

## [2.4.0 (2026-05-06)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.4.0)

### Added
- Added minimap button support to enable/disable the addon quickly.
- Added `/arc status` command to show current addon version and status.
- Added support for `/arc enable once` and `/arc disable once`.
- Added missing options to the panel and updated visual.
- Added `CONTRIBUTING.md` with local development and check guidance.
- Added localization for user-facing strings, with English as the default and optional per-locale overrides.

### Changed
- Bumped version due to new patch.
- Changed `/arc` to list available commands.
- Changed slash command handling to use shared helpers and cleaner option updates.
- Changed release packaging to use `.tmp` artifacts with stricter output validation.
- Changed CI check execution to use simpler, script-based single-mode jobs.

### Removed
- Removed `/arc help` command (help is now shown automatically with `/arc`).
- Removed legacy `/arc enableonce` and `/arc disableonce` command forms.

## [2.3.1 (2026-03-16)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.3.1)

### Changed
- Bumped version due to new patch.

## [2.3.0 (2026-01-05)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.3.0)

### Added
- Added feature to skip once by holding shift during a role check.

## [2.2.3 (2025-10-09)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.2.3)

### Changed
- Bumped version due to new patch and early Midnight support.

## [2.2.2 (2025-07-15)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.2.2)

### Fixed
- Issue where enabling the addon once would cause it to remain permanently active.

## [2.2.1 (2025-07-14)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.2.1)

### Fixed
- Issue with the incorrect packaging of the latest release.

### Changed
- Removed unused file from `.gitattributes`.

## [2.2.0 (2025-07-11)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.2.0)

### Added
- Added an option to enable the addon once for the next upcoming role check.

### Changed
- Bumped version due to new patch.

## [2.1.2 (2025-02-19)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.1.2)

### Changed
- Bumped version due to new patch.

## [2.1.1 (2024-12-30)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.1.1)

### Changed
- Bumped version due to new patch.

## [2.1.0 (2024-12-02)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.1.0)

### Added
- Added an option to disable the addon for the first role check upon changing role (@Pegoth).

### Changed
- Bumped version due to new patch.

## [2.0.0 (2024-08-05)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/2.0.0)

### Fixed
- Check for the enabled state of the addon on acceptance of the role check.

### Added
- Added an option to disable the addon whilst being AFK.
- Added an icon to identify the addon in the Addons option screen.

### Changed
- Adapted the color of the commands to be corresponding with the logo color.

## [1.11.0 (2024-08-04)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.11.0)

### Fixed
- Capability with new changes to the WoW Settings API.

### Added
- Added a feature to disable first role check upon each login.
- Added a command to open the options for the addon.

### Changed
- Restructured the command list with more fitting naming.
- Bumped version due to new patch.

## [1.10.0 (2024-06-10)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.10.0)

### Fixed
- Issue with populating the options panel (@rodrigodias4).

### Changed
- Bumped version due to new patch.

## [1.9.0 (2024-02-13)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.9.0)

### Changed
- Bumped version due to new patch.

## [1.8.0 (2023-12-18)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.8.0)

### Changed
- Bumped version due to new patch.

## [1.7.0 (2023-08-08)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.7.0)

### Added
- Added fallback for invalid commands.
- Added in-game docs for the addon.

### Changed
- Bumped version due to new patch.
- Fixed position of settings panel checkbox.
- Simplified code execution for the hook events on the buttons by removing unnecessary code.
- Changed the final newline rule to be false.
- Fixed uppercase mismatch on words of the docs and panels.

### Removed
- The option for automatic acceptance of dungeon queues upon receiving an invite has been disabled due to hardware protection since patch `10.1.5`.

## [1.6.0 (2023-05-22)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.6.0)

### Changed
- Bumped version due to new patch.

## [1.5.0 (2023-01-10)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.5.0)

### Changed
- Bumped version due to new patch.

## [1.4.0 (2022-06-13)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.4.0)

### Changed
- Bumped version due to new patch.

## [1.3.0 (2022-02-28)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.3.0)

### Changed
- Bumped version due to new patch.

## [1.2.4 (2021-12-15)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.2.4)

### Added
- Added LICENSE for the project.

### Changed
- Updated `.editorconfig`, `.gitattributes` and `.gitignore`.

## [1.2.3 (2021-10-28)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.2.3)

### Changed
- Bumped version due to new patch.

## [1.2.2 (2021-10-28)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.2.2)

### Added
- Added `.gitattributes`, `.editorconfig` and `CHANGELOG.md`.

## [1.2.1 (2021-07-04)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.2.1)

### Changed
- Bumped version due to new patch.

## [1.2.0 (2021-03-01)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.2.0)

### Added
- Added support to disable the addon once.

### Changed
- Changed the general command to also display whether the addon is enabled or not.
- Changed the tooltips to be more precise.

## [1.1.0 (2021-02-22)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.1.0)

### Added
- Added support to enable and disable the addon using commands.
- Added support to enable and disable the addon the interface options.

## [1.0.0 (2021-02-18)](https://github.com/jordinbrouwer/AutomaticRoleCheck/releases/tag/1.0.0)

First release.
