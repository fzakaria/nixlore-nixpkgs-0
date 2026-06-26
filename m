From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terminal-notifier: refactor
Date: Fri, 26 Jun 2026 05:45:35 +0000
Message-ID: <533878.c4806716784@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878#issuecomment-4806716784
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 533878`
Commit: [`9dd5fa58dfcb5107001ab97688e0e485cfad42f0`](https://github.com/NixOS/nixpkgs/commit/9dd5fa58dfcb5107001ab97688e0e485cfad42f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dd5fa58dfcb5107001ab97688e0e485cfad42f0..pull/533878/head))
Merge: [`18f1566701b33f2db012e3edbc000e2ebd4e093b`](https://github.com/NixOS/nixpkgs/commit/18f1566701b33f2db012e3edbc000e2ebd4e093b)

Triggered by @cohei (3477497)
Logs: https://github.com/cohei/nixpkgs-review-gha/actions/runs/28213590075/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- moonraker
:white_check_mark: 15 packages built:

- apprise (python313Packages.apprise)
- borgmatic
- changedetection-io
- healthchecks
- mealie
- nemorosa
- pinchflat
- prefect (python313Packages.prefect)
- prometheus-borgmatic-exporter
- python313Packages.pync
- python314Packages.apprise
- python314Packages.pync
- shelfmark
- terminal-notifier
- unifi-protect-backup
