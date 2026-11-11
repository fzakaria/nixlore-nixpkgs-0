From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-script-exporter: 3.2.1 -> 3.3.0
Date: Wed, 11 Nov 2026 11:47:27 +0000
Message-ID: <584496.c6794971831@nixpkgs.nixlore.dev>
In-Reply-To: <584496@nixpkgs.nixlore.dev>
References: <584496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584496#issuecomment-6794971831
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584496`
Commit: [`7d26bad841d84ba3597adc38036f4480f34e384a`](https://github.com/NixOS/nixpkgs/commit/7d26bad841d84ba3597adc38036f4480f34e384a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d26bad841d84ba3597adc38036f4480f34e384a..pull/584496/head))
Merge: [`5324f525e7cca97caf75b3454c3e38659c2d9cd8`](https://github.com/NixOS/nixpkgs/commit/5324f525e7cca97caf75b3454c3e38659c2d9cd8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43014426120/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aiqnwr77d8xh3d0hr9liiw97haaillcr-script_exporter-3.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0lc9kqlh4ikb3n12albf1maw5llp82s-script_exporter-3.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-script-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-script-exporter
