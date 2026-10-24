From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-java: 1.37.3 -> 1.39.0
Date: Sat, 24 Oct 2026 22:26:19 +0000
Message-ID: <572673.c6390311022@nixpkgs.nixlore.dev>
In-Reply-To: <572673@nixpkgs.nixlore.dev>
References: <572673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572673#issuecomment-6390311022
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572673`
Commit: [`0ed196fd4f018dc918eb5a167b07acee80d015d3`](https://github.com/NixOS/nixpkgs/commit/0ed196fd4f018dc918eb5a167b07acee80d015d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ed196fd4f018dc918eb5a167b07acee80d015d3..pull/572673/head))
Merge: [`34bbe4e839a08c10bc4481430eb99dbd72822e10`](https://github.com/NixOS/nixpkgs/commit/34bbe4e839a08c10bc4481430eb99dbd72822e10)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40137864216/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbli12n8hrfbjzaz25ir6dqdnqvgp67z-pulumi-java-1.37.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f17cp4y6gpbkgz6pzzizzrpp7r3359ix-pulumi-java-1.37.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80nv9cmyrjwg28sm70c9qyn18r5fqxln-pulumi-java-1.37.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java
