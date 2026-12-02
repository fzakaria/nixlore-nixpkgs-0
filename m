From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headplane: 0.8.1 -> 0.8.2
Date: Wed, 02 Dec 2026 00:17:01 +0000
Message-ID: <596210.c7330361834@nixpkgs.nixlore.dev>
In-Reply-To: <596210@nixpkgs.nixlore.dev>
References: <596210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596210#issuecomment-7330361834
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 596210`
Commit: [`9ab2f0dfc72448abf6e940108cd08deb4624af97`](https://github.com/NixOS/nixpkgs/commit/9ab2f0dfc72448abf6e940108cd08deb4624af97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ab2f0dfc72448abf6e940108cd08deb4624af97..pull/596210/head))
Merge: [`60e428a0f2a7ca2862cb01396b4bbf79bbc0cbc7`](https://github.com/NixOS/nixpkgs/commit/60e428a0f2a7ca2862cb01396b4bbf79bbc0cbc7)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/46776791013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/nqcv02dpv5vjfsy39j88vabv5pzsl1am-headplane-agent-0.8.2 \
  /nix/store/r4dag4gj94y73qiqckyns14kz713q8a8-headplane-0.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/fjaqw19mhl0klbsxwqygqfffaf2bs0zn-headplane-agent-0.8.2 \
  /nix/store/n5lwkffcxxg7xx53sfmlaz817d9n8y2b-headplane-0.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- headplane-agent
- headplane

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- headplane-agent
- headplane
