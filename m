From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant-desktop: 0.5.0 -> 0.5.7
Date: Sat, 11 Jul 2026 01:28:13 +0000
Message-ID: <540565.c4941121415@nixpkgs.nixlore.dev>
In-Reply-To: <540565@nixpkgs.nixlore.dev>
References: <540565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540565#issuecomment-4941121415
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540565`
Commit: [`057c027a2b377cb545433cb80d2d22e0e6308aaa`](https://github.com/NixOS/nixpkgs/commit/057c027a2b377cb545433cb80d2d22e0e6308aaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/057c027a2b377cb545433cb80d2d22e0e6308aaa..pull/540565/head))
Merge: [`c846a8c8408ddf3b9e00ad49b501b0a9f050c9c6`](https://github.com/NixOS/nixpkgs/commit/c846a8c8408ddf3b9e00ad49b501b0a9f050c9c6)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29134258959/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fqq8snwx8gyjijrq6sm43aqvrcckg3c7-music-assistant-desktop-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5m4lkmbfnr8ngd0m7205cv5w0xc42jik-music-assistant-desktop-0.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jc0jl29vy2x5hsqsgwxi3hdp8p661yzc-music-assistant-desktop-0.5.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- music-assistant-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- music-assistant-desktop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- music-assistant-desktop
