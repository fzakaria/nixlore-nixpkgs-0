From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplebluez: 0.11.0 -> 1.1.0
Date: Sat, 26 Sep 2026 12:06:10 +0000
Message-ID: <516661.c5846126794@nixpkgs.nixlore.dev>
In-Reply-To: <516661@nixpkgs.nixlore.dev>
References: <516661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516661#issuecomment-5846126794
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 516661`
Commit: [`ec82f0308676131f5ce30928479cde4437dc4d31`](https://github.com/NixOS/nixpkgs/commit/ec82f0308676131f5ce30928479cde4437dc4d31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec82f0308676131f5ce30928479cde4437dc4d31..pull/516661/head))
Merge: [`4e1e3660835c9c2f0d39137dfd98da363a16e258`](https://github.com/NixOS/nixpkgs/commit/4e1e3660835c9c2f0d39137dfd98da363a16e258)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36240714617/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/jb9403hld2pa6jk4ff7x9mf7pd6ki7hy-simplebluez-1.1.0-dev \
  /nix/store/ihiv22wk4prqld65s00gfn6d6c8mn79y-simplebluez-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/h6idmhhj098i03sydv74k7k5m1fc4l39-simplebluez-1.1.0-dev \
  /nix/store/hfvkwrx9caq7byrpy8mh2wcbl4q2gbia-simplebluez-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplebluez

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- simplebluez
