From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: 0.17.0-alpha -> 0.17.6
Date: Fri, 23 Oct 2026 07:38:14 +0000
Message-ID: <555376.c6359970975@nixpkgs.nixlore.dev>
In-Reply-To: <555376@nixpkgs.nixlore.dev>
References: <555376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555376#issuecomment-6359970975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555376`
Commit: [`b8240069dd9ecad0dbc2f864b4fd8e9dd18d4dec`](https://github.com/NixOS/nixpkgs/commit/b8240069dd9ecad0dbc2f864b4fd8e9dd18d4dec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8240069dd9ecad0dbc2f864b4fd8e9dd18d4dec..pull/555376/head))
Merge: [`9f73e26f95e3b0d622f6bca38f4d7010ff6141d4`](https://github.com/NixOS/nixpkgs/commit/9f73e26f95e3b0d622f6bca38f4d7010ff6141d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39916956330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q39wr3s9phx1ciccaymhr1b1lk4llcia-lightning-terminal-0.17.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4k1my0n4ka8333v43gsf2pnv7wyrff2v-lightning-terminal-0.17.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7wj19ihvm0shw3l9dkwyd74jxkhqcx0-lightning-terminal-0.17.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lightning-terminal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lightning-terminal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lightning-terminal
