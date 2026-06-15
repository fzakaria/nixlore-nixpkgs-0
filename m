From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-26.05] treewide: remove usage of CSC_IDENTITY_AUTO_DISCOVERY
Date: Mon, 15 Jun 2026 00:27:46 +0000
Message-ID: <531794.c4703584503@nixpkgs.nixlore.dev>
In-Reply-To: <531794@nixpkgs.nixlore.dev>
References: <531794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531794#issuecomment-4703584503
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x `nixpkgs-review` result for [#531794](https://github.com/NixOS/nixpkgs/pull/531794)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7095f96`](https://github.com/Defelo/nixpkgs-review-gha/commit/7095f966ab4fc67ccf3e487ae3c0ce4ab45d4874))

Command: `nixpkgs-review pr 531794`
Commit: [`4315267b9d45e39b756c9b4596293e27145c65e2`](https://github.com/NixOS/nixpkgs/commit/4315267b9d45e39b756c9b4596293e27145c65e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4315267b9d45e39b756c9b4596293e27145c65e2..pull/531794/head))
Merge: [`1802f2f685986808b73c13ec15ba753b07d99a47`](https://github.com/NixOS/nixpkgs/commit/1802f2f685986808b73c13ec15ba753b07d99a47)

Logs: https://github.com/TomaSajt/nixpkgs-review-gha/actions/runs/27516075462/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :x: 1 package failed to build:

- teams-for-linux

  :white_check_mark: 10 packages built:

- drawio
- drawio-headless
- gridtracker2
- kando
- mqtt-explorer
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- super-productivity
- voicevox

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :x: 1 package failed to build:

- teams-for-linux

  :white_check_mark: 10 packages built:

- drawio
- drawio-headless
- gridtracker2
- kando
- mqtt-explorer
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- super-productivity
- voicevox

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :x: 3 packages failed to build:

- mqtt-explorer
- super-productivity
- teams-for-linux

  :white_check_mark: 9 packages built:

- drawio
- drawio-headless
- gridtracker2
- kando
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- signal-desktop
- voicevox

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :x: 1 package failed to build:

- super-productivity

  :white_check_mark: 12 packages built:

- drawio
- drawio-headless
- gridtracker2
- kando
- mqtt-explorer
- opencode-desktop
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- signal-desktop
- teams-for-linux
- voicevox
