From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual-image: 0.13.2 -> 0.14.1
Date: Wed, 07 Oct 2026 21:21:49 +0000
Message-ID: <570272.c6047105499@nixpkgs.nixlore.dev>
In-Reply-To: <570272@nixpkgs.nixlore.dev>
References: <570272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570272#issuecomment-6047105499
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 570272`
Commit: [`6d0427cd54399566111a17272a4b683d2afaffbd`](https://github.com/NixOS/nixpkgs/commit/6d0427cd54399566111a17272a4b683d2afaffbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d0427cd54399566111a17272a4b683d2afaffbd..pull/570272/head))
Merge: [`691035a889e802fad07b6866eb1817a76b960a9b`](https://github.com/NixOS/nixpkgs/commit/691035a889e802fad07b6866eb1817a76b960a9b)

Triggered by @gaelj (8884632)
Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/37686919031/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.sendspin
- python314Packages.sendspin
:white_check_mark: 5 packages built:

- jiratui
- python313Packages.textual-image
- python314Packages.textual-image
- oterm
- rclip

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python313Packages.sendspin
- python314Packages.sendspin
:white_check_mark: 5 packages built:

- jiratui
- python313Packages.textual-image
- python314Packages.textual-image
- oterm
- rclip

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- jiratui
- oterm
- python313Packages.textual-image
- python314Packages.textual-image
- rclip
