From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] networkmanager-ssh: init at 1.4.2
Date: Sat, 13 Dec 2025 21:14:37 +0000
Message-ID: <468695.c3649818537@nixpkgs.nixlore.dev>
In-Reply-To: <468695@nixpkgs.nixlore.dev>
References: <468695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468695#issuecomment-3649818537
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468695`
Commit: [`3d8d7edbd7aefdd5b53c45f774aa12b444c84d52`](https://github.com/NixOS/nixpkgs/commit/3d8d7edbd7aefdd5b53c45f774aa12b444c84d52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d8d7edbd7aefdd5b53c45f774aa12b444c84d52..pull/468695/head))
Merge: [`26ac35579832bddf4578e6f4b7da14b3acd1756a`](https://github.com/NixOS/nixpkgs/commit/26ac35579832bddf4578e6f4b7da14b3acd1756a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20197926290

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468695-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xixpa16xavdcpa1m3xz32csvssdyh77b-NetworkManager-ssh-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468695-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nl25k31v3rvj41lg274599xv4c459gnc-NetworkManager-ssh-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- networkmanager-ssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- networkmanager-ssh
