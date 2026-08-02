From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gyroflow: add aarch64-darwin support; fix build; gyroflow-bin: drop
Date: Sun, 02 Aug 2026 21:00:30 +0000
Message-ID: <548433.c5160318645@nixpkgs.nixlore.dev>
In-Reply-To: <548433@nixpkgs.nixlore.dev>
References: <548433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548433#issuecomment-5160318645
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 548433`
Commit: [`902d82b9f9d7f45ee792b20adaa328a422fefd3f`](https://github.com/NixOS/nixpkgs/commit/902d82b9f9d7f45ee792b20adaa328a422fefd3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/902d82b9f9d7f45ee792b20adaa328a422fefd3f..pull/548433/head))
Merge: [`0bf650e60bf153258344035ccb2e530961a296f6`](https://github.com/NixOS/nixpkgs/commit/0bf650e60bf153258344035ccb2e530961a296f6)

Triggered by @BatteredBunny (52951851)
Logs: https://github.com/BatteredBunny/nixpkgs-review-gha/actions/runs/30766459299/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- fladder
- gyroflow
- mdk-sdk

---
### `aarch64-linux`
:x: 2 packages failed to build:

- fladder
- mdk-sdk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- gyroflow
- mdk-sdk
