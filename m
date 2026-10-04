From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual-image: 0.13.2 -> 0.14.1
Date: Sun, 04 Oct 2026 21:11:31 +0000
Message-ID: <570272.c5984425127@nixpkgs.nixlore.dev>
In-Reply-To: <570272@nixpkgs.nixlore.dev>
References: <570272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570272#issuecomment-5984425127
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 570272`
Commit: [`5ae77d20e2dc288a374e23d87cbd33ddf599cbfb`](https://github.com/NixOS/nixpkgs/commit/5ae77d20e2dc288a374e23d87cbd33ddf599cbfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ae77d20e2dc288a374e23d87cbd33ddf599cbfb..pull/570272/head))
Merge: [`abdce9a88fd0da0d0e45ed47df86f958f2135af1`](https://github.com/NixOS/nixpkgs/commit/abdce9a88fd0da0d0e45ed47df86f958f2135af1)

Triggered by @gaelj (8884632)
Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/37232799086/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- jiratui
- python313Packages.sendspin
- python314Packages.sendspin
:white_check_mark: 4 packages built:

- python313Packages.textual-image
- python314Packages.textual-image
- oterm
- rclip

---
### `aarch64-linux`
:x: 3 packages failed to build:

- jiratui
- python313Packages.sendspin
- python314Packages.sendspin
:white_check_mark: 4 packages built:

- python313Packages.textual-image
- python314Packages.textual-image
- oterm
- rclip

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- jiratui
:white_check_mark: 4 packages built:

- oterm
- python313Packages.textual-image
- python314Packages.textual-image
- rclip
