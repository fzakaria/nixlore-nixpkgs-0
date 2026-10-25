From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-plugins.matrix-synapse-mjolnir-antispam: 1.12.1 -> 2.0.1
Date: Sun, 25 Oct 2026 01:16:13 +0000
Message-ID: <576250.c6391835619@nixpkgs.nixlore.dev>
In-Reply-To: <576250@nixpkgs.nixlore.dev>
References: <576250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576250#issuecomment-6391835619
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576250`
Commit: [`9ac7f918bac40b951ea197071990d6ad100c8189`](https://github.com/NixOS/nixpkgs/commit/9ac7f918bac40b951ea197071990d6ad100c8189) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ac7f918bac40b951ea197071990d6ad100c8189..pull/576250/head))
Merge: [`9bd374a00529f1d949f7a442821580e143a8d9f3`](https://github.com/NixOS/nixpkgs/commit/9bd374a00529f1d949f7a442821580e143a8d9f3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40149122677/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/si2s2smz2ifaa58v12zc5laqsxj3xvhg-python3.14-matrix-synapse-mjolnir-antispam-2.0.1 \
  /nix/store/jw6w14iygn7k47vbczklnipczxd77xwq-python3.14-matrix-synapse-mjolnir-antispam-2.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cvpcrjc9g7a7ak5i9yajp5wacbrvqqxl-python3.14-matrix-synapse-mjolnir-antispam-2.0.1 \
  /nix/store/x1nhjyq58xp1yi8czrgbj45l9kvkvq7b-python3.14-matrix-synapse-mjolnir-antispam-2.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
