From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 138.0.3351.121 -> 139.0.3405.86
Date: Fri, 08 Aug 2025 00:38:23 +0000
Message-ID: <431892.c3166228426@nixpkgs.nixlore.dev>
In-Reply-To: <431892@nixpkgs.nixlore.dev>
References: <431892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431892#issuecomment-3166228426
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431892`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16818952938

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431892-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/n9r7hbhagjsqk0jb4j2zj7vw004zdvrw-microsoft-edge-139.0.3405.86
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- microsoft-edge

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
