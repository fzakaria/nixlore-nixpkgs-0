From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq-go: enable structuredAttrs
Date: Sun, 29 Nov 2026 03:46:05 +0000
Message-ID: <594761.c7250246440@nixpkgs.nixlore.dev>
In-Reply-To: <594761@nixpkgs.nixlore.dev>
References: <594761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594761#issuecomment-7250246440
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 594761 -p yq-go`
Commit: [`ddf10d298d3ce64f219fb30db357ab7b6ff88219`](https://github.com/NixOS/nixpkgs/commit/ddf10d298d3ce64f219fb30db357ab7b6ff88219) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddf10d298d3ce64f219fb30db357ab7b6ff88219..pull/594761/head))
Merge: [`77b4931c8bf19fdeb6ef1982bd0e5bd199015a28`](https://github.com/NixOS/nixpkgs/commit/77b4931c8bf19fdeb6ef1982bd0e5bd199015a28)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/46221601348/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/d85m0f9bizhgn2cp3smldfg516wdiink-yq-go-4.54.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ag69vcdd2237zikjjglkdry81bi5zfhg-yq-go-4.54.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yq-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yq-go
