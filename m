From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaysettings: fix GTK 4.20 build
Date: Fri, 14 Nov 2025 13:21:50 +0000
Message-ID: <461570.c3532742819@nixpkgs.nixlore.dev>
In-Reply-To: <461570@nixpkgs.nixlore.dev>
References: <461570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461570#issuecomment-3532742819
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461570`
Commit: [`7457c976cd425ebe7deb13ab1546fc39c9699338`](https://github.com/NixOS/nixpkgs/commit/7457c976cd425ebe7deb13ab1546fc39c9699338) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7457c976cd425ebe7deb13ab1546fc39c9699338..pull/461570/head))
Merge: [`d7e203ee8ab9253d47d06d8bebf235502096b30c`](https://github.com/NixOS/nixpkgs/commit/d7e203ee8ab9253d47d06d8bebf235502096b30c)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/19365628288

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461570-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/7dv9pfspxlb9ghrnn6zsg5mr6azcdpqy-swaysettings-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461570-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/rk09wd4bwjx360x19xq15q266g62k084-swaysettings-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- swaysettings

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- swaysettings

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
