From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Tue, 20 Oct 2026 20:58:33 +0000
Message-ID: <431137.c6301341298@nixpkgs.nixlore.dev>
In-Reply-To: <431137@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#issuecomment-6301341298
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 431137`
Commit: [`0de74aa1fbfdbab3be9c5e20365cff9345376e61`](https://github.com/NixOS/nixpkgs/commit/0de74aa1fbfdbab3be9c5e20365cff9345376e61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0de74aa1fbfdbab3be9c5e20365cff9345376e61..pull/431137/head))
Merge: [`74582abfe3fae5f55619fa3ff3c97658100c4527`](https://github.com/NixOS/nixpkgs/commit/74582abfe3fae5f55619fa3ff3c97658100c4527)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39495153518/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ca23dhd861b9d32d31gs6alx1iyd4d1l-core-0-unstable-2026-10-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- core

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
