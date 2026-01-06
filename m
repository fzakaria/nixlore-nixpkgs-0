From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: 0.11.1-etke50 -> 0.11.1-etke51
Date: Tue, 06 Jan 2026 14:59:54 +0000
Message-ID: <477455.c3715030651@nixpkgs.nixlore.dev>
In-Reply-To: <477455@nixpkgs.nixlore.dev>
References: <477455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477455#issuecomment-3715030651
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477455`
Commit: [`9ab09daefd694759d78f80897f9c3e79ec749cf7`](https://github.com/NixOS/nixpkgs/commit/9ab09daefd694759d78f80897f9c3e79ec749cf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ab09daefd694759d78f80897f9c3e79ec749cf7..pull/477455/head))
Merge: [`a61366fb5c028b15c519470120c047ab2febfb18`](https://github.com/NixOS/nixpkgs/commit/a61366fb5c028b15c519470120c047ab2febfb18)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20751442966

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477455-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0vaj52xajqx8jcf046871bx1y7k3vqys-synapse-admin-etkecc-0.11.1-etke51
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477455-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q7070vs4nkh1k3q1y4p2fyl36g2gf93l-synapse-admin-etkecc-0.11.1-etke51
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477455-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pb0cqfwb514k9s8wyf9isvqf3qvz1x85-synapse-admin-etkecc-0.11.1-etke51
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477455-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vv3wdbb22q1xnfr0127b9sqbigw94d61-synapse-admin-etkecc-0.11.1-etke51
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
