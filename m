From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet-messenger-cli: init at 0.3.1
Date: Tue, 29 Jul 2025 16:21:19 +0000
Message-ID: <429400.c3133219334@nixpkgs.nixlore.dev>
In-Reply-To: <429400@nixpkgs.nixlore.dev>
References: <429400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429400#issuecomment-3133219334
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429400`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16601612483

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429400-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/1zqcgv4r94545kkxpi6j7m7nz5j9g90n-gnunet-messenger-cli-0.3.1 \
  /nix/store/z92623cqp66413p4yza5x86v9y6611k6-libgnunetchat
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429400-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xdr5rmlz57ph45zsphxd1wz9agz2pzbn-gnunet-messenger-cli-0.3.1 \
  /nix/store/afia5anpf6rcfg9pmppsq1c15a7wkyl5-libgnunetchat
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429400-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/r12lwmnz8gckbr1fj2smfrr172pbp4sx-gnunet-messenger-cli-0.3.1 \
  /nix/store/3h4s8jdjidr5n97pvhkypda5fcgas2h9-libgnunetchat
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429400-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0jgqhvvc8ka45qz1kx191gc5rxb2s92h-gnunet-messenger-cli-0.3.1 \
  /nix/store/8gxlm7kfpkmn4vwr7k45wjp57yxg973b-libgnunetchat
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gnunet-messenger-cli
- libgnunetchat

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- gnunet-messenger-cli
- libgnunetchat

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gnunet-messenger-cli
- libgnunetchat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gnunet-messenger-cli
- libgnunetchat
