From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima, lima-additional-guestagents: 1.2.0 -> 1.2.1
Date: Sun, 27 Jul 2025 04:34:34 +0000
Message-ID: <428759.c3123896000@nixpkgs.nixlore.dev>
In-Reply-To: <428759@nixpkgs.nixlore.dev>
References: <428759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428759#issuecomment-3123896000
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428759`
Commit: `ed889fb40b730c2475ee3d5850eec810dbe15966`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- colima
- lima
- lima-additional-guestagents

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- colima
- lima
- lima-additional-guestagents

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- colima
- lima
- lima-additional-guestagents

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- colima
- lima
- lima-additional-guestagents

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428759 --package pkgs.lima.passthru.tests`
Commit: `ed889fb40b730c2475ee3d5850eec810dbe15966`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pkgs.lima.passthru.tests.additionalAgents
- pkgs.lima.passthru.tests.minimalAgent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pkgs.lima.passthru.tests.additionalAgents
- pkgs.lima.passthru.tests.minimalAgent

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- pkgs.lima.passthru.tests.additionalAgents
- pkgs.lima.passthru.tests.minimalAgent

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- pkgs.lima.passthru.tests.additionalAgents
- pkgs.lima.passthru.tests.minimalAgent

---

`nix config show sandbox` returned `true` in all tested environments
