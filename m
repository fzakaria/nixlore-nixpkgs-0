From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unfold: 1.0.4 -> 1.0.5
Date: Mon, 30 Nov 2026 00:04:57 +0000
Message-ID: <595035.c7264951678@nixpkgs.nixlore.dev>
In-Reply-To: <595035@nixpkgs.nixlore.dev>
References: <595035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595035#issuecomment-7264951678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595035`
Commit: [`241c3fab441cb6cb91fd9d920635d052e0275691`](https://github.com/NixOS/nixpkgs/commit/241c3fab441cb6cb91fd9d920635d052e0275691) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/241c3fab441cb6cb91fd9d920635d052e0275691..pull/595035/head))
Merge: [`28afda9fb99e43890ebcc5927c879d62b77215cc`](https://github.com/NixOS/nixpkgs/commit/28afda9fb99e43890ebcc5927c879d62b77215cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326532986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m4235bf5vibngkrjxz3xsrbrh3k39j5z-unfold-1.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hddkh7xsqw3vb1drznw9nry4n9xqyblx-unfold-1.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unfold

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unfold
