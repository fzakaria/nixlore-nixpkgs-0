From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dl-librescore: bump nodejs version
Date: Mon, 09 Nov 2026 07:25:32 +0000
Message-ID: <585290.c6734613038@nixpkgs.nixlore.dev>
In-Reply-To: <585290@nixpkgs.nixlore.dev>
References: <585290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585290#issuecomment-6734613038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585290`
Commit: [`47f36f3aafa01057f6bc7c9d5665d8f24b19c417`](https://github.com/NixOS/nixpkgs/commit/47f36f3aafa01057f6bc7c9d5665d8f24b19c417) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47f36f3aafa01057f6bc7c9d5665d8f24b19c417..pull/585290/head))
Merge: [`f2a13016afc027548b85db0f7e189a895ba48699`](https://github.com/NixOS/nixpkgs/commit/f2a13016afc027548b85db0f7e189a895ba48699)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42578567162/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3q7hmrmf0786k48zrccxnzf018nxybyc-dl-librescore-0.35.40
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5iibm42zxpp1cvksw245b4p6k5g8w66j-dl-librescore-0.35.40
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dl-librescore

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dl-librescore

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
