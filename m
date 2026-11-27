From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-java: 1.85.1 -> 1.86.0
Date: Fri, 27 Nov 2026 04:55:37 +0000
Message-ID: <593749.c7210205779@nixpkgs.nixlore.dev>
In-Reply-To: <593749@nixpkgs.nixlore.dev>
References: <593749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593749#issuecomment-7210205779
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593749`
Commit: [`ba3e59f65558cda90ce0d90c6b1be0084bdcd777`](https://github.com/NixOS/nixpkgs/commit/ba3e59f65558cda90ce0d90c6b1be0084bdcd777) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba3e59f65558cda90ce0d90c6b1be0084bdcd777..pull/593749/head))
Merge: [`ff2124d95a7ef34abbd9d6dd8d36f11f0aa21534`](https://github.com/NixOS/nixpkgs/commit/ff2124d95a7ef34abbd9d6dd8d36f11f0aa21534)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45941731513/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i876w1nbsvncb6mh2vmgvgf3wi9ysncs-protoc-gen-grpc-java-1.86.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m68libcp8xr9sllgyzycmwihryb1d6lj-protoc-gen-grpc-java-1.86.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwcb6pmbqccs1mfbngbgqcynw9gf27hd-protoc-gen-grpc-java-1.86.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protoc-gen-grpc-java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protoc-gen-grpc-java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- protoc-gen-grpc-java
