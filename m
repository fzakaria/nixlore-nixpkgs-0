From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terminal-notifier: build from source, cleanup, adopt
Date: Wed, 24 Jun 2026 09:43:41 +0000
Message-ID: <515280.c4787916278@nixpkgs.nixlore.dev>
In-Reply-To: <515280@nixpkgs.nixlore.dev>
References: <515280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515280#issuecomment-4787916278
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 515280`
Commit: [`cb772b9e7c0b1b3c86cf29ef02abade58df3fcae`](https://github.com/NixOS/nixpkgs/commit/cb772b9e7c0b1b3c86cf29ef02abade58df3fcae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb772b9e7c0b1b3c86cf29ef02abade58df3fcae..pull/515280/head))
Merge: [`ebfb32991bcef6fdc1d3ba72aebef5a0860f8b9d`](https://github.com/NixOS/nixpkgs/commit/ebfb32991bcef6fdc1d3ba72aebef5a0860f8b9d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/28087659321/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- python314Packages.prefect

  :x: 2 packages failed to build:

- moonraker
- pinchflat

  :white_check_mark: 14 packages built:

- apprise (python313Packages.apprise)
- borgmatic
- changedetection-io
- healthchecks
- mealie
- nemorosa
- prefect (python313Packages.prefect)
- prometheus-borgmatic-exporter
- python313Packages.pync
- python314Packages.apprise
- python314Packages.pync
- shelfmark
- terminal-notifier
- unifi-protect-backup
