From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: 0.9.1 -> 0.10.0
Date: Tue, 24 Nov 2026 13:31:31 +0000
Message-ID: <592290.c7132954258@nixpkgs.nixlore.dev>
In-Reply-To: <592290@nixpkgs.nixlore.dev>
References: <592290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592290#issuecomment-7132954258
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 592290`
Commit: [`36d5c62fb6ffe6850850315443c2e68ee10e5047`](https://github.com/NixOS/nixpkgs/commit/36d5c62fb6ffe6850850315443c2e68ee10e5047) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36d5c62fb6ffe6850850315443c2e68ee10e5047..pull/592290/head))
Merge: [`8ffa2753cd3d0130ea69c0a3311195a9de9669aa`](https://github.com/NixOS/nixpkgs/commit/8ffa2753cd3d0130ea69c0a3311195a9de9669aa)

Triggered by @acid-bong (94849097)
Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/45403857508/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/9cqrj5p3wpqlps37knyvvc60gsaxdzkd-mpDris2-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/5qh2hm2nw1x4qfa32i2l4kc5f1zmifz3-mpDris2-0.10.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mpdris2

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mpdris2
