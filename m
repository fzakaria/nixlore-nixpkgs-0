From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freifunk-meshviewer: 13.2.0 -> 14.0.0
Date: Mon, 16 Nov 2026 22:02:21 +0000
Message-ID: <588616.c6930713968@nixpkgs.nixlore.dev>
In-Reply-To: <588616@nixpkgs.nixlore.dev>
References: <588616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588616#issuecomment-6930713968
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588616`
Commit: [`4dff056e9f02f294a3217512915a4409ccb0d684`](https://github.com/NixOS/nixpkgs/commit/4dff056e9f02f294a3217512915a4409ccb0d684) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4dff056e9f02f294a3217512915a4409ccb0d684..pull/588616/head))
Merge: [`d2834540430d243c3d062f29f6cade906eae50e9`](https://github.com/NixOS/nixpkgs/commit/d2834540430d243c3d062f29f6cade906eae50e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43965629491/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/axjj2hhm0kp7f442n29fgc3mhxvdx1rp-freifunk-meshviewer-14.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pb8xin7ab2avfba312zahxi4wjkhbyj1-freifunk-meshviewer-14.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freifunk-meshviewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freifunk-meshviewer
