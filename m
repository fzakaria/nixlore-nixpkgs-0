From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarasa-gothic: 1.0.43 -> 1.0.44
Date: Fri, 27 Nov 2026 04:13:26 +0000
Message-ID: <593862.c7209622544@nixpkgs.nixlore.dev>
In-Reply-To: <593862@nixpkgs.nixlore.dev>
References: <593862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593862#issuecomment-7209622544
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593862`
Commit: [`e41034d121f5b7ce3696f334960b359c5d038b68`](https://github.com/NixOS/nixpkgs/commit/e41034d121f5b7ce3696f334960b359c5d038b68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e41034d121f5b7ce3696f334960b359c5d038b68..pull/593862/head))
Merge: [`2255f4216d87d7e96471c8d0cd34d72cfef8756f`](https://github.com/NixOS/nixpkgs/commit/2255f4216d87d7e96471c8d0cd34d72cfef8756f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937883116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sywkgmy29bwnvjlmvcnrn92g62p1z5kh-sarasa-gothic-1.0.44
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xfqnwz3wrpgyg8yvdnrjlv4zz1d9jylh-sarasa-gothic-1.0.44
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2l45025b9ps969hkihnb0s50zxpkh8f-sarasa-gothic-1.0.44
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sarasa-gothic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sarasa-gothic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sarasa-gothic
