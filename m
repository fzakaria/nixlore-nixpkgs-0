From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterjs-server: 1.5.5 -> 1.6.1
Date: Thu, 26 Nov 2026 01:17:20 +0000
Message-ID: <593353.c7179623546@nixpkgs.nixlore.dev>
In-Reply-To: <593353@nixpkgs.nixlore.dev>
References: <593353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593353#issuecomment-7179623546
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593353`
Commit: [`e454c073b162f863602c40b62063a6ff04198223`](https://github.com/NixOS/nixpkgs/commit/e454c073b162f863602c40b62063a6ff04198223) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e454c073b162f863602c40b62063a6ff04198223..pull/593353/head))
Merge: [`0d8f281f246a5dde838667d948ce276d6910d872`](https://github.com/NixOS/nixpkgs/commit/0d8f281f246a5dde838667d948ce276d6910d872)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734361503/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04g8c2l3n72h29nq2p09pa0899krzcqm-matterjs-server-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gbrlp5ivy0qqcyn6ljyv7wfcpvfyfnfz-matterjs-server-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matterjs-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matterjs-server
