From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terminal-notifier: refactor
Date: Mon, 13 Jul 2026 18:54:13 +0000
Message-ID: <533878.c4961486116@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878#issuecomment-4961486116
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 533878`
Commit: [`93711db5e441f1e7b06ee983c19818fb93f4ed3a`](https://github.com/NixOS/nixpkgs/commit/93711db5e441f1e7b06ee983c19818fb93f4ed3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93711db5e441f1e7b06ee983c19818fb93f4ed3a..pull/533878/head))
Merge: [`461bb759ae35042c3e566820e7ec362661229fff`](https://github.com/NixOS/nixpkgs/commit/461bb759ae35042c3e566820e7ec362661229fff)

Triggered by @cohei (3477497)
Logs: https://github.com/cohei/nixpkgs-review-gha/actions/runs/29272955786/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- pinchflat
:white_check_mark: 16 packages built:

- apprise (python314Packages.apprise)
- borgmatic
- changedetection-io
- healthchecks
- mealie
- moonraker
- nemorosa
- prefect (python314Packages.prefect)
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python313Packages.prefect
- python313Packages.pync
- python314Packages.pync
- shelfmark
- terminal-notifier
- unifi-protect-backup
