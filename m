From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] music-assistant: 2.10.6 -> 2.10.8
Date: Sat, 24 Oct 2026 00:21:54 +0000
Message-ID: <576995.c6377450503@nixpkgs.nixlore.dev>
In-Reply-To: <576995@nixpkgs.nixlore.dev>
References: <576995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576995#issuecomment-6377450503
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 576995`
Commit: [`5394510dc8ba8d0d73742eb4a7c38fec96e5e8fe`](https://github.com/NixOS/nixpkgs/commit/5394510dc8ba8d0d73742eb4a7c38fec96e5e8fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5394510dc8ba8d0d73742eb4a7c38fec96e5e8fe..pull/576995/head))
Merge: [`55376e9b8bf950aa6e100000f3b4f4d34c682238`](https://github.com/NixOS/nixpkgs/commit/55376e9b8bf950aa6e100000f3b4f4d34c682238)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40043871151/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.sendspin
- python314Packages.sendspin

  :white_check_mark: 6 packages built:

- airplay-cli
- python313Packages.aiosendspin
- python313Packages.aiosendspin-mpris
- python314Packages.aiosendspin
- python314Packages.aiosendspin-mpris
- ledfx

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.sendspin
- python314Packages.sendspin
- ledfx

  :white_check_mark: 5 packages built:

- airplay-cli
- python313Packages.aiosendspin
- python313Packages.aiosendspin-mpris
- python314Packages.aiosendspin
- python314Packages.aiosendspin-mpris

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.aiosendspin
- python313Packages.aiosendspin-mpris
- python314Packages.aiosendspin
- python314Packages.aiosendspin-mpris

  :white_check_mark: 1 package built:

- airplay-cli
