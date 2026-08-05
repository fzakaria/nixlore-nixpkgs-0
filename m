From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: drop bundled Windows executables from node_modules
Date: Wed, 05 Aug 2026 11:44:39 +0000
Message-ID: <549498.c5191296217@nixpkgs.nixlore.dev>
In-Reply-To: <549498@nixpkgs.nixlore.dev>
References: <549498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549498#issuecomment-5191296217
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549498`
Commit: [`63b172c04ded5719bf812f12d62224e20da21e6e`](https://github.com/NixOS/nixpkgs/commit/63b172c04ded5719bf812f12d62224e20da21e6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63b172c04ded5719bf812f12d62224e20da21e6e..pull/549498/head))
Merge: [`43c16157a6fe89cd055b5a623677f375631e8825`](https://github.com/NixOS/nixpkgs/commit/43c16157a6fe89cd055b5a623677f375631e8825)

Triggered by @sheeeng (305414)
Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/31001909402/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- opencode
- opencode-desktop

---
### `aarch64-linux`
:x: 2 packages failed to build:

- opencode
- opencode-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- opencode
- opencode-desktop
