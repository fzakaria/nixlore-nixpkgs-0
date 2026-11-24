From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] yt-dlp: 2026.10.26 -> 2026.11.23
Date: Tue, 24 Nov 2026 11:52:34 +0000
Message-ID: <592529.c7130664677@nixpkgs.nixlore.dev>
In-Reply-To: <592529@nixpkgs.nixlore.dev>
References: <592529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592529#issuecomment-7130664677
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 592529 -p yt-dlp`
Commit: [`2f6e0d1686640d6684ffa4e2ae89df027855fab5`](https://github.com/NixOS/nixpkgs/commit/2f6e0d1686640d6684ffa4e2ae89df027855fab5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f6e0d1686640d6684ffa4e2ae89df027855fab5..pull/592529/head))
Merge: [`b26e3c452bb9db1e399333c04b71af1adc654a84`](https://github.com/NixOS/nixpkgs/commit/b26e3c452bb9db1e399333c04b71af1adc654a84)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45387667037/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2wf7v74ildy7ymbxvafqy7a822vdxwwk-yt-dlp-2026.11.23-dist \
  /nix/store/5bl220qq3my83gjr5asqaxcpl9yn18wf-yt-dlp-2026.11.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/knsb99gfkfhii11292plkcx4a6lyh506-yt-dlp-2026.11.23 \
  /nix/store/ixjjwwzjd29gglcihirraih6c0fy33db-yt-dlp-2026.11.23-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yt-dlp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yt-dlp
