From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri-qt6.lomiri-ui-toolkit: 1.3.5907 -> 1.3.5908
Date: Wed, 16 Sep 2026 02:55:48 +0000
Message-ID: <562089.r5218047487@nixpkgs.nixlore.dev>
In-Reply-To: <562089@nixpkgs.nixlore.dev>
References: <562089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562089#pullrequestreview-5218047487
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562089`
Commit: `e4bd6d3ee60d22f8169539ccf058348658b20040`

---
### `x86_64-linux`

  :white_check_mark: 36 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- libayatana-common
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.lomiri-ui-toolkit
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.lomiri
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.teleports

---

All `.passthru.tests` of all rebuilt packages pass, except:

- `lomiri.lomiri-system-settings.passthru.tests.standalone`: Also fails on master, will be fixed by #563747

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
