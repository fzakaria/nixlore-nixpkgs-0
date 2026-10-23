From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 8.2.4133.87 -> 8.2.4133.94
Date: Fri, 23 Oct 2026 22:15:17 +0000
Message-ID: <577873.c6375811424@nixpkgs.nixlore.dev>
In-Reply-To: <577873@nixpkgs.nixlore.dev>
References: <577873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577873#issuecomment-6375811424
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577873`
Commit: [`001efb1256c88859ae67e197dceef4b78cd4895b`](https://github.com/NixOS/nixpkgs/commit/001efb1256c88859ae67e197dceef4b78cd4895b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/001efb1256c88859ae67e197dceef4b78cd4895b..pull/577873/head))
Merge: [`582aa6ec166e3fffde24234469770a354a11143d`](https://github.com/NixOS/nixpkgs/commit/582aa6ec166e3fffde24234469770a354a11143d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032085701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xslhclgyw6dgmy9nj3d7sdsx3fvfq0y-vivaldi-8.2.4133.94
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6csb6jr4pz36fbbh1ikxlwlz238h4yj3-vivaldi-8.2.4133.94
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vivaldi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vivaldi
