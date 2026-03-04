From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.10.30 -> 0.12.4
Date: Wed, 04 Mar 2026 13:03:07 +0000
Message-ID: <496103.c3997419449@nixpkgs.nixlore.dev>
In-Reply-To: <496103@nixpkgs.nixlore.dev>
References: <496103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496103#issuecomment-3997419449
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496103`
Commit: [`0f42ad248dd942395b604cd660971bac6d1248c8`](https://github.com/NixOS/nixpkgs/commit/0f42ad248dd942395b604cd660971bac6d1248c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f42ad248dd942395b604cd660971bac6d1248c8..pull/496103/head))
Merge: [`14bb347141aa4eb5601d2c348a10650354026dcb`](https://github.com/NixOS/nixpkgs/commit/14bb347141aa4eb5601d2c348a10650354026dcb)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/22669692934

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496103-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/krlyd6qn9g9py1kyhbk0pib0jvc62qz2-modrinth-app-unwrapped-0.11.2 \
  /nix/store/bj3nc48gf8bcsrjxmn2drpgrdhx9izqd-modrinth-app-0.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
