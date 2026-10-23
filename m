From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-hdr-layer-kwin6: 0-unstable-2026-03-25 -> 0-unstable-2026-08-05
Date: Fri, 23 Oct 2026 12:22:40 +0000
Message-ID: <551868.c6364769663@nixpkgs.nixlore.dev>
In-Reply-To: <551868@nixpkgs.nixlore.dev>
References: <551868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551868#issuecomment-6364769663
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551868`
Commit: [`8f2a33315c6d8863cbe3d6f11831f92aa0e2e59c`](https://github.com/NixOS/nixpkgs/commit/8f2a33315c6d8863cbe3d6f11831f92aa0e2e59c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f2a33315c6d8863cbe3d6f11831f92aa0e2e59c..pull/551868/head))
Merge: [`744ccecaa63bc6e8e5911eeac3cad3b0fdb19495`](https://github.com/NixOS/nixpkgs/commit/744ccecaa63bc6e8e5911eeac3cad3b0fdb19495)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39952142151/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qzp7fp93jcjp2f8143n8kbh2p8bdl1wb-vulkan-hdr-layer-kwin6-0-unstable-2026-08-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cz65fcifvyjgvjrsj7xrs83l07w3vzz-vulkan-hdr-layer-kwin6-0-unstable-2026-08-05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vulkan-hdr-layer-kwin6

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vulkan-hdr-layer-kwin6

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
