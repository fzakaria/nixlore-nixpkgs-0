From: "backspace-phill" <backspace-phill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiiuse: move lib to lib output in darwin
Date: Sun, 10 May 2026 16:55:02 +0000
Message-ID: <518728.c4415828374@nixpkgs.nixlore.dev>
In-Reply-To: <518728@nixpkgs.nixlore.dev>
References: <518728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518728#issuecomment-4415828374
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518728`
Commit: [`aed34419de4a09ac9628ae23e4a6fa4946a3d375`](https://github.com/NixOS/nixpkgs/commit/aed34419de4a09ac9628ae23e4a6fa4946a3d375) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aed34419de4a09ac9628ae23e4a6fa4946a3d375..pull/518728/head))
Merge: [`fb961095838736f4a87ac1329629467353a552cb`](https://github.com/NixOS/nixpkgs/commit/fb961095838736f4a87ac1329629467353a552cb)

Logs: https://github.com/backspace-phill/nixpkgs-review-gha/actions/runs/25634146147

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- supertuxkart
- tests.config-nix-unit
- wiiuse
- wiiuse.dev
- wiiuse.doc
- wiiuse.lib

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- supertuxkart
- tests.config-nix-unit
- wiiuse
- wiiuse.dev
- wiiuse.doc
- wiiuse.lib

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- supertuxkart

  :white_check_mark: 5 packages built:

- tests.config-nix-unit
- wiiuse
- wiiuse.dev
- wiiuse.doc
- wiiuse.lib

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- supertuxkart
- tests.config-nix-unit
- wiiuse
- wiiuse.dev
- wiiuse.doc
- wiiuse.lib
