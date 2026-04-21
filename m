From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri-qt6.lomiri-api: 0.3.0 -> 0.3.1
Date: Tue, 21 Apr 2026 17:10:01 +0000
Message-ID: <510752.r4149560919@nixpkgs.nixlore.dev>
In-Reply-To: <510752@nixpkgs.nixlore.dev>
References: <510752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510752#pullrequestreview-4149560919
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510752`
Commit: `d663bea328ccdd7c12ce83e7c6a37aa8a7a379e3`

---
### `x86_64-linux`

  :white_check_mark: 72 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- libayatana-common
- lomiri-qt6.gmenuharness
- lomiri-qt6.lomiri-api
- lomiri-qt6.lomiri-api.dev
- lomiri-qt6.lomiri-api.doc
- lomiri-qt6.lomiri-app-launch
- lomiri-qt6.lomiri-app-launch.dev
- lomiri-qt6.lomiri-app-launch.doc
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-content-hub.dev
- lomiri-qt6.lomiri-content-hub.examples
- lomiri-qt6.lomiri-download-manager
- lomiri-qt6.lomiri-download-manager.dev
- lomiri-qt6.lomiri-indicator-network
- lomiri-qt6.lomiri-indicator-network.dev
- lomiri-qt6.lomiri-thumbnailer
- lomiri-qt6.lomiri-thumbnailer.dev
- lomiri-qt6.lomiri-thumbnailer.doc
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.lomiri-url-dispatcher.dev
- lomiri-qt6.lomiri-url-dispatcher.lib
- lomiri-qt6.morph-browser
- lomiri.gmenuharness
- lomiri.lomiri
- lomiri.lomiri-api
- lomiri.lomiri-api.dev
- lomiri.lomiri-api.doc
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-download-manager
- lomiri.lomiri-download-manager.dev
- lomiri.lomiri-download-manager.doc
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-notifications
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-thumbnailer
- lomiri.lomiri-thumbnailer.dev
- lomiri.lomiri-thumbnailer.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- nixpkgs-manual

---

All `.passthru.tests` of all rebuilt packages (sans gallery app and thumbnailer, i don't want to sit through a `deno` rebuild…) pass. LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
