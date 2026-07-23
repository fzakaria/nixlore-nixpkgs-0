From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] protozero: 1.8.1 -> 1.8.2
Date: Thu, 23 Jul 2026 09:31:15 +0000
Message-ID: <544688.c5056790354@nixpkgs.nixlore.dev>
In-Reply-To: <544688@nixpkgs.nixlore.dev>
References: <544688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544688#issuecomment-5056790354
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544688`
Commit: [`ff79292932115ff9d35bd50b5fe88e8e65f3222f`](https://github.com/NixOS/nixpkgs/commit/ff79292932115ff9d35bd50b5fe88e8e65f3222f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff79292932115ff9d35bd50b5fe88e8e65f3222f..pull/544688/head))
Merge: [`87c311cb01b884140289f7fd562646697b6dec26`](https://github.com/NixOS/nixpkgs/commit/87c311cb01b884140289f7fd562646697b6dec26)

Logs: https://github.com/autra/nixpkgs-review-gha/actions/runs/29992941781/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)

  :white_check_mark: 9 packages built:

- libosmium
- mapnik
- nominatim
- osm2pgsql
- osmium-tool
- perlPackages.Tirex (perl5Packages.Tirex)
- protozero
- python313Packages.pyosmium
- python314Packages.pyosmium

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- libosmium
- mapnik
- nominatim
- osm2pgsql
- osmium-tool
- perlPackages.Tirex (perl5Packages.Tirex)
- protozero
- python313Packages.pyosmium
- python314Packages.pyosmium

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- libosmium
- nominatim
- osm2pgsql
- osmium-tool
- protozero
- python313Packages.pyosmium
- python314Packages.pyosmium

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 9 packages built:

- libosmium
- mapnik
- nominatim
- osm2pgsql
- osmium-tool
- perlPackages.Tirex (perl5Packages.Tirex)
- protozero
- python313Packages.pyosmium
- python314Packages.pyosmium
