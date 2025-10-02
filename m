From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: 0.11.1-etke47 -> 0.11.1-etke48
Date: Thu, 02 Oct 2025 18:36:27 +0000
Message-ID: <448047.c3362492218@nixpkgs.nixlore.dev>
In-Reply-To: <448047@nixpkgs.nixlore.dev>
References: <448047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448047#issuecomment-3362492218
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448047`
Commit: [`2df6e6364b4ec4168729a1baac700e5e0fa8f8bc`](https://github.com/NixOS/nixpkgs/commit/2df6e6364b4ec4168729a1baac700e5e0fa8f8bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2df6e6364b4ec4168729a1baac700e5e0fa8f8bc..pull/448047/head))
Merge: [`b42a6d756483451b49b00d5fbecce6add7a5366c`](https://github.com/NixOS/nixpkgs/commit/b42a6d756483451b49b00d5fbecce6add7a5366c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18202005752

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448047-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9cljaz84xnyqg9ga7y5spxd1qvfnhz96-synapse-admin-etkecc-0.11.1-etke48
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448047-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9h7q06dccd70rn3k2y9b5ss78fkn0ms3-synapse-admin-etkecc-0.11.1-etke48
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448047-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c8fbqq0dlpnhzj2m3mbyl6idqxhwayir-synapse-admin-etkecc-0.11.1-etke48
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448047-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dvxz93r7zch1ddzsqgbnq149p9lmczvj-synapse-admin-etkecc-0.11.1-etke48
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
