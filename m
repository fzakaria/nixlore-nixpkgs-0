From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel: 7.27.1 -> 7.27.2
Date: Sat, 26 Sep 2026 12:59:12 +0000
Message-ID: <563913.c5846465375@nixpkgs.nixlore.dev>
In-Reply-To: <563913@nixpkgs.nixlore.dev>
References: <563913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563913#issuecomment-5846465375
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 563913`
Commit: [`3ffcd804895363ed88051ff0733b59f5bd73d173`](https://github.com/NixOS/nixpkgs/commit/3ffcd804895363ed88051ff0733b59f5bd73d173) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ffcd804895363ed88051ff0733b59f5bd73d173..pull/563913/head))
Merge: [`ba75068421faf89b9c6a3188c48b722d49311185`](https://github.com/NixOS/nixpkgs/commit/ba75068421faf89b9c6a3188c48b722d49311185)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36239945143/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/iiyk8m7r37ymka7rzzwxkzlzqm1507gb-sdrangel-7.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/lw76d3xmy6jifcf9msfnhmjii3dm7638-sdrangel-7.27.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/ammqy1rph8s4cbhgs832g7rfmd66cr3l-sdrangel-7.27.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sdrangel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sdrangel

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sdrangel
