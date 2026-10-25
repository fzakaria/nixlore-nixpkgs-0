From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtabmap: 0.23.8 -> 0.24.2
Date: Sun, 25 Oct 2026 04:02:01 +0000
Message-ID: <569233.c6393223200@nixpkgs.nixlore.dev>
In-Reply-To: <569233@nixpkgs.nixlore.dev>
References: <569233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569233#issuecomment-6393223200
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 569233`
Commit: [`4ce99cd45c6fea82942e00e972f045e7cabf8869`](https://github.com/NixOS/nixpkgs/commit/4ce99cd45c6fea82942e00e972f045e7cabf8869) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ce99cd45c6fea82942e00e972f045e7cabf8869..pull/569233/head))
Merge: [`defaa6708dd6fb8e9d6a6a8f0e8eaf69eb3f7324`](https://github.com/NixOS/nixpkgs/commit/defaa6708dd6fb8e9d6a6a8f0e8eaf69eb3f7324)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40157520234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nd3k294clgib563nfp0p9sqpdx473l3l-rtabmap-0.24.2 \
  /nix/store/snrf3s387hlnx1w6pqlrdf38vvf590df-rtabmap-0.24.2-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s3rkgmyml3iayfwsc9rkj10gp6kd6wa5-rtabmap-0.24.2 \
  /nix/store/a2nqg06y62q709bkq5bnjgj0i0hgjlh6-rtabmap-0.24.2-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rtabmap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rtabmap
