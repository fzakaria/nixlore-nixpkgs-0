From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.10.7 -> 2026.11.1, use tmp dir hook
Date: Sun, 22 Nov 2026 01:15:47 +0000
Message-ID: <590187.c7072090553@nixpkgs.nixlore.dev>
In-Reply-To: <590187@nixpkgs.nixlore.dev>
References: <590187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590187#issuecomment-7072090553
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 590187 -p cloudflared`
Commit: [`de56f2b410490ea96b2d5c496b1a74631eb24598`](https://github.com/NixOS/nixpkgs/commit/de56f2b410490ea96b2d5c496b1a74631eb24598) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de56f2b410490ea96b2d5c496b1a74631eb24598..pull/590187/head))
Merge: [`ae73604bdb8288b95d5fe524a39af6b524c76c4b`](https://github.com/NixOS/nixpkgs/commit/ae73604bdb8288b95d5fe524a39af6b524c76c4b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44970206709/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2xzcyw0m85dlg242b0nbc2d35wdysv8x-cloudflared-2026.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudflared
