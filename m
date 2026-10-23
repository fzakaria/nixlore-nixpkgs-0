From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemdgenie: 0.99.0-unstable-2026-07-27 -> 0.99.0-unstable-2026-11-03
Date: Fri, 23 Oct 2026 09:59:49 +0000
Message-ID: <554477.c6362347957@nixpkgs.nixlore.dev>
In-Reply-To: <554477@nixpkgs.nixlore.dev>
References: <554477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554477#issuecomment-6362347957
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554477`
Commit: [`20d65c264670e5b4653bfd3a9a6b9f8a300d06af`](https://github.com/NixOS/nixpkgs/commit/20d65c264670e5b4653bfd3a9a6b9f8a300d06af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20d65c264670e5b4653bfd3a9a6b9f8a300d06af..pull/554477/head))
Merge: [`2cf9cb368c9b8bb4a989ee9e89c51e94760c0ddd`](https://github.com/NixOS/nixpkgs/commit/2cf9cb368c9b8bb4a989ee9e89c51e94760c0ddd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39927197431/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vrx4svj59h619n6q94main3964dm3f4v-systemdgenie-0.99.0-unstable-2026-10-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4cs4hfg8j05myqz8mqa9118wjrg5wpd-systemdgenie-0.99.0-unstable-2026-10-12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- systemdgenie

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- systemdgenie

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
