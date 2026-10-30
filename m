From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2026.10.14.08.27.stable_01 -> 0.2026.11.04.08.17.stable_01
Date: Fri, 30 Oct 2026 06:44:42 +0000
Message-ID: <580345.c6516726403@nixpkgs.nixlore.dev>
In-Reply-To: <580345@nixpkgs.nixlore.dev>
References: <580345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580345#issuecomment-6516726403
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580345`
Commit: [`545dd3fb7e09c1f6e25a93aec58f43708dd6c1be`](https://github.com/NixOS/nixpkgs/commit/545dd3fb7e09c1f6e25a93aec58f43708dd6c1be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/545dd3fb7e09c1f6e25a93aec58f43708dd6c1be..pull/580345/head))
Merge: [`5138a6489d7d76c59964c9c1528f0235965520ab`](https://github.com/NixOS/nixpkgs/commit/5138a6489d7d76c59964c9c1528f0235965520ab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41015378460/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/knns0d17sywkxi0q1dijgic4dkmkcc03-warp-terminal-0.2026.10.21.08.25.stable_02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k41b9hjfzm2an484i4nmcrdf45aqlc7l-warp-terminal-0.2026.10.21.08.25.stable_02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53i4k8gc0g67xw4r6fw7pw94h1h3z4p9-warp-terminal-0.2026.10.21.08.25.stable_02
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- warp-terminal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- warp-terminal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- warp-terminal
