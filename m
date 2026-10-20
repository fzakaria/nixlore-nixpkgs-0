From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termpicker: init at 1.5.2
Date: Tue, 20 Oct 2026 00:25:41 +0000
Message-ID: <434142.c6280376318@nixpkgs.nixlore.dev>
In-Reply-To: <434142@nixpkgs.nixlore.dev>
References: <434142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434142#issuecomment-6280376318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 434142`
Commit: [`dcf6ce1d76937298d385c008f65d0ead779f8604`](https://github.com/NixOS/nixpkgs/commit/dcf6ce1d76937298d385c008f65d0ead779f8604) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcf6ce1d76937298d385c008f65d0ead779f8604..pull/434142/head))
Merge: [`3fe733223dc50c94ebea1fa4cb5bf6ed7a871365`](https://github.com/NixOS/nixpkgs/commit/3fe733223dc50c94ebea1fa4cb5bf6ed7a871365)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39346884395/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40x1y586y66g9p33043sqa2pk9yp466k-termpicker-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cyipxi7pq3ijvi89c1kd87i5xbc9za2f-termpicker-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termpicker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termpicker

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
