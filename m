From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iqtree: 3.1.3 -> 3.1.4
Date: Thu, 22 Oct 2026 20:17:39 +0000
Message-ID: <561933.c6350381601@nixpkgs.nixlore.dev>
In-Reply-To: <561933@nixpkgs.nixlore.dev>
References: <561933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561933#issuecomment-6350381601
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561933`
Commit: [`dd6d74eb7a7655ac44052a3a8a49359e6e224e03`](https://github.com/NixOS/nixpkgs/commit/dd6d74eb7a7655ac44052a3a8a49359e6e224e03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd6d74eb7a7655ac44052a3a8a49359e6e224e03..pull/561933/head))
Merge: [`7b9467a0f4dad8bba32a09f17f65224710030100`](https://github.com/NixOS/nixpkgs/commit/7b9467a0f4dad8bba32a09f17f65224710030100)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39844947136/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qzyi6a3cvzvpw88x5x6dagxl683jq390-iqtree-3.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wmx6ylvn275mh9q15k57f4iqicx257pm-iqtree-3.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- iqtree

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- iqtree

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
