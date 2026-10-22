From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.mitsubishi: 0.6.0 -> 0.6.1
Date: Thu, 22 Oct 2026 20:35:03 +0000
Message-ID: <561892.c6350727766@nixpkgs.nixlore.dev>
In-Reply-To: <561892@nixpkgs.nixlore.dev>
References: <561892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561892#issuecomment-6350727766
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561892`
Commit: [`66d839cfab16cdb86e864be68ebf493395e87e36`](https://github.com/NixOS/nixpkgs/commit/66d839cfab16cdb86e864be68ebf493395e87e36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66d839cfab16cdb86e864be68ebf493395e87e36..pull/561892/head))
Merge: [`a2e8dbb2ef9409058929ceb37aebd4cfeec156d8`](https://github.com/NixOS/nixpkgs/commit/a2e8dbb2ef9409058929ceb37aebd4cfeec156d8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39847596978/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hd3bhzzg025l1z6mdks262v7fs11wj0v-python3.14-pymitsubishi-mitsubishi-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jv4jzm1srxcrcra0ii89bygijbkwf050-python3.14-pymitsubishi-mitsubishi-0.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.mitsubishi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.mitsubishi

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
