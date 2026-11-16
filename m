From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sniproxy: 0.25.0 -> 0.26.0
Date: Mon, 16 Nov 2026 21:06:42 +0000
Message-ID: <589146.c6929347331@nixpkgs.nixlore.dev>
In-Reply-To: <589146@nixpkgs.nixlore.dev>
References: <589146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589146#issuecomment-6929347331
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589146`
Commit: [`7c160128816888508d6a2bf82d4127dd82ecc24c`](https://github.com/NixOS/nixpkgs/commit/7c160128816888508d6a2bf82d4127dd82ecc24c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c160128816888508d6a2bf82d4127dd82ecc24c..pull/589146/head))
Merge: [`eee171b37745c5f5945df5172e0d910a485ae7fb`](https://github.com/NixOS/nixpkgs/commit/eee171b37745c5f5945df5172e0d910a485ae7fb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43955278066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32cixndvcmhgxanba3fr606mszq42mwi-sniproxy-0.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqccazz1vbsiwm31cbr4bay61ljd7wr4-sniproxy-0.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sniproxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sniproxy
