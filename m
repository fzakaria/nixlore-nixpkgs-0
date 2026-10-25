From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signls: 0.7.1 -> 0.9.0
Date: Sun, 25 Oct 2026 03:49:56 +0000
Message-ID: <536847.c6393128637@nixpkgs.nixlore.dev>
In-Reply-To: <536847@nixpkgs.nixlore.dev>
References: <536847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536847#issuecomment-6393128637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 536847`
Commit: [`63cd57e2b91d7e2dc7a06d1c4cc7938b6fcd282a`](https://github.com/NixOS/nixpkgs/commit/63cd57e2b91d7e2dc7a06d1c4cc7938b6fcd282a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63cd57e2b91d7e2dc7a06d1c4cc7938b6fcd282a..pull/536847/head))
Merge: [`5190045912bbd17cd15f60642d484b80f8ccad25`](https://github.com/NixOS/nixpkgs/commit/5190045912bbd17cd15f60642d484b80f8ccad25)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40159492960/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3gk2nx98cwjai5zp80sh6fspmfi7hws-signls-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwalkrdr8py0aag9clgk9iv147haapcz-signls-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- signls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- signls
