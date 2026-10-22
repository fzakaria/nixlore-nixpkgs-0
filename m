From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-videobridge: 2.3-307-g4bb0aead1 -> 2.3-318-gbf271b11f
Date: Thu, 22 Oct 2026 09:03:49 +0000
Message-ID: <565773.c6336964252@nixpkgs.nixlore.dev>
In-Reply-To: <565773@nixpkgs.nixlore.dev>
References: <565773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565773#issuecomment-6336964252
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565773`
Commit: [`455a83559637160caaf4fb907578acfc8fdfc2a7`](https://github.com/NixOS/nixpkgs/commit/455a83559637160caaf4fb907578acfc8fdfc2a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/455a83559637160caaf4fb907578acfc8fdfc2a7..pull/565773/head))
Merge: [`a0641abf36e526485977ec08396b71439d03d337`](https://github.com/NixOS/nixpkgs/commit/a0641abf36e526485977ec08396b71439d03d337)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39751899111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iw29s308pvwaxfimpjnzzs0xgi0zb2l0-jitsi-videobridge2-2.3-318-gbf271b11f
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vq7cfpi84ypj4yz7vw3frlgx7ly84rb3-jitsi-videobridge2-2.3-318-gbf271b11f
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jitsi-videobridge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jitsi-videobridge

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
