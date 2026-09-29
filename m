From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplebluez: 1.1.0 -> 1.2.0
Date: Tue, 29 Sep 2026 15:39:23 +0000
Message-ID: <568100.c5893522030@nixpkgs.nixlore.dev>
In-Reply-To: <568100@nixpkgs.nixlore.dev>
References: <568100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568100#issuecomment-5893522030
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568100`
Commit: [`1c1ab471f6b401d49396d6b46b960e982820f28b`](https://github.com/NixOS/nixpkgs/commit/1c1ab471f6b401d49396d6b46b960e982820f28b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c1ab471f6b401d49396d6b46b960e982820f28b..pull/568100/head))
Merge: [`2a71332ad4134ba720224aa25440357caf3a23a9`](https://github.com/NixOS/nixpkgs/commit/2a71332ad4134ba720224aa25440357caf3a23a9)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36591450526/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/y5i1qgp3cglayizxcwzbm1q6agc0yqdw-simplebluez-1.2.0-dev \
  /nix/store/9j7a098wkwic8nrjn2imn1rmhmwwgqls-simplebluez-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/qxk33fgz2ghdzz6zn58nzkmdmm2p7q5p-simplebluez-1.2.0-dev \
  /nix/store/y3gqkvc7qd263g5avnf1f625z0k3kan8-simplebluez-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplebluez

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- simplebluez
