From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmetronome: 1.4.1 -> 1.4.2
Date: Wed, 11 Nov 2026 11:17:34 +0000
Message-ID: <585426.c6794385824@nixpkgs.nixlore.dev>
In-Reply-To: <585426@nixpkgs.nixlore.dev>
References: <585426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585426#issuecomment-6794385824
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585426`
Commit: [`005c2406940b52798ed902d51bced2aba139ab49`](https://github.com/NixOS/nixpkgs/commit/005c2406940b52798ed902d51bced2aba139ab49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/005c2406940b52798ed902d51bced2aba139ab49..pull/585426/head))
Merge: [`68fcf83e7d8c5c2703241b919013cbbb606c843b`](https://github.com/NixOS/nixpkgs/commit/68fcf83e7d8c5c2703241b919013cbbb606c843b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43010321947/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbdf1la12rq43z47czw31lxm16lwcymq-kmetronome-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ylgavn0iwi2qibaf8m76lwndkxllkllz-kmetronome-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kmetronome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kmetronome
