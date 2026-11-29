From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldendict-ng: 26.11.0 -> 26.11.1
Date: Sun, 29 Nov 2026 00:11:43 +0000
Message-ID: <594679.c7247941682@nixpkgs.nixlore.dev>
In-Reply-To: <594679@nixpkgs.nixlore.dev>
References: <594679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594679#issuecomment-7247941682
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594679`
Commit: [`085e1833a395f35c06fa68f088dcf9ee91aa088d`](https://github.com/NixOS/nixpkgs/commit/085e1833a395f35c06fa68f088dcf9ee91aa088d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/085e1833a395f35c06fa68f088dcf9ee91aa088d..pull/594679/head))
Merge: [`906ae4f7f68bf3cfe69039517cc86d91d4293696`](https://github.com/NixOS/nixpkgs/commit/906ae4f7f68bf3cfe69039517cc86d91d4293696)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204601956/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68s8y1l0yhmahd85mpkdj5zgxngdmfa1-goldendict-ng-26.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rh1mn9vv3vz8xx721vcxz56iarl5h7f0-goldendict-ng-26.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goldendict-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goldendict-ng
