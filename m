From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: 0-unstable-2026-09-26 -> 0-unstable-2026-09-30
Date: Fri, 09 Oct 2026 11:05:28 +0000
Message-ID: <571837.c6079627535@nixpkgs.nixlore.dev>
In-Reply-To: <571837@nixpkgs.nixlore.dev>
References: <571837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571837#issuecomment-6079627535
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 571837`
Commit: [`d95c11959bbd2560225a5a512e7e4d8a8f473a30`](https://github.com/NixOS/nixpkgs/commit/d95c11959bbd2560225a5a512e7e4d8a8f473a30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d95c11959bbd2560225a5a512e7e4d8a8f473a30..pull/571837/head))
Merge: [`bf3e2bab7a3c0f7582e43a8222977f7fa1b40565`](https://github.com/NixOS/nixpkgs/commit/bf3e2bab7a3c0f7582e43a8222977f7fa1b40565)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37919596356/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/8i50qi9i149iqfccp9bgsf5k6v4vc46s-steelix-0-unstable-2026-09-30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/f2fr5la2gzhjlrb98fyyi6gb32cyc6lg-steelix-0-unstable-2026-09-30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/fhjn1k76lh6wncmnvpkjnkgkym9rdvgj-steelix-0-unstable-2026-09-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steelix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steelix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steelix
