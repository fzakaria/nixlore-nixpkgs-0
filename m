From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-ollama: 0.19.1 -> 0.20.0
Date: Tue, 17 Nov 2026 13:33:36 +0000
Message-ID: <589453.c6949547081@nixpkgs.nixlore.dev>
In-Reply-To: <589453@nixpkgs.nixlore.dev>
References: <589453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589453#issuecomment-6949547081
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589453`
Commit: [`4206d4b78009875e5ca1038eba4c8a092e6d9d56`](https://github.com/NixOS/nixpkgs/commit/4206d4b78009875e5ca1038eba4c8a092e6d9d56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4206d4b78009875e5ca1038eba4c8a092e6d9d56..pull/589453/head))
Merge: [`aa18c32a7686a2448386df682e812a5e32982615`](https://github.com/NixOS/nixpkgs/commit/aa18c32a7686a2448386df682e812a5e32982615)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44091613377/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/8v5199zh8s5yfqhj9ib9ad975m537r0w-python3.14-llm-ollama-0.20.0-dist \
  /nix/store/47y0v4cmx42lwzq3vzq9sc441yjpm872-python3.13-llm-ollama-0.20.0 \
  /nix/store/y4mr466vml4fjllpavl21gbl344rs58b-python3.14-llm-ollama-0.20.0 \
  /nix/store/6jy7az05ski7agjj0slykj1zkv633vfs-python3.13-llm-ollama-0.20.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/yg7k164z526zi792g4pqb8gy5mclmfqv-python3.13-llm-ollama-0.20.0 \
  /nix/store/821p7r6ddjwfkldsm2ci1vhw7c60pdaj-python3.13-llm-ollama-0.20.0-dist \
  /nix/store/ygn34psdr7jm49s56if3vda2panyyrj6-python3.14-llm-ollama-0.20.0-dist \
  /nix/store/8j5sqcmcahxfahq7h0cbrd293w92lw8f-python3.14-llm-ollama-0.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llm-ollama
- python314Packages.llm-ollama

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.llm-ollama
- python314Packages.llm-ollama
