From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] restic: 0.18.0 -> 0.18.1
Date: Wed, 22 Oct 2025 22:35:53 +0000
Message-ID: <454463.c3434421500@nixpkgs.nixlore.dev>
In-Reply-To: <454463@nixpkgs.nixlore.dev>
References: <454463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454463#issuecomment-3434421500
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454463`
Commit: [`a4ea6fe6273565bd4433cd1faaad3dbd070ca487`](https://github.com/NixOS/nixpkgs/commit/a4ea6fe6273565bd4433cd1faaad3dbd070ca487) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4ea6fe6273565bd4433cd1faaad3dbd070ca487..pull/454463/head))
Merge: [`a25ab21d243ebc581017b90576c8019067839a06`](https://github.com/NixOS/nixpkgs/commit/a25ab21d243ebc581017b90576c8019067839a06)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18731326809

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- backrest
- deja-dup
- prometheus-restic-exporter
- restic
- resticprofile
- restique

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- backrest
- deja-dup
- prometheus-restic-exporter
- restic
- resticprofile
- restique

---
### `x86_64-darwin` (sandbox = false)

  :x: 5 packages failed to build:

- backrest
- prometheus-restic-exporter
- restic
- resticprofile
- restique

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 5 packages built:

- backrest
- prometheus-restic-exporter
- restic
- resticprofile
- restique
