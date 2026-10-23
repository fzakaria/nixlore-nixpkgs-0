From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcl: 26.2.1.222.1617 -> 26.3.2.330.1443
Date: Fri, 23 Oct 2026 03:33:15 +0000
Message-ID: <558640.c6356728043@nixpkgs.nixlore.dev>
In-Reply-To: <558640@nixpkgs.nixlore.dev>
References: <558640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558640#issuecomment-6356728043
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558640`
Commit: [`8901966f18b666bfee33b3779b46f35a15aa0d68`](https://github.com/NixOS/nixpkgs/commit/8901966f18b666bfee33b3779b46f35a15aa0d68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8901966f18b666bfee33b3779b46f35a15aa0d68..pull/558640/head))
Merge: [`8edff7e6806057a3a6dae5477d8065f064007f18`](https://github.com/NixOS/nixpkgs/commit/8edff7e6806057a3a6dae5477d8065f064007f18)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39895240827/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vdgrizwb767hy5rqa2jinrrxi4hs96l-sqlcl-26.3.0.260.1620
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqlcl

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
