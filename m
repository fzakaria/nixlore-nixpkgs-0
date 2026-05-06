From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] perlPackages.{various}: fix build
Date: Wed, 06 May 2026 20:20:29 +0000
Message-ID: <517349.c4391790629@nixpkgs.nixlore.dev>
In-Reply-To: <517349@nixpkgs.nixlore.dev>
References: <517349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517349#issuecomment-4391790629
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517349`
Commit: [`a46253dc772488afbed9ca9f66b236f8f295064f`](https://github.com/NixOS/nixpkgs/commit/a46253dc772488afbed9ca9f66b236f8f295064f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a46253dc772488afbed9ca9f66b236f8f295064f..pull/517349/head))
Merge: [`7380114a4b13f3845775e212d494a6090940943b`](https://github.com/NixOS/nixpkgs/commit/7380114a4b13f3845775e212d494a6090940943b)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/25458461632

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- glpi-agent
- perlPackages.BerkeleyDB (perl5Packages.BerkeleyDB)
- perlPackages.BerkeleyDB.devdoc (perl5Packages.BerkeleyDB.devdoc)
- perlPackages.BoostGeometryUtils (perl5Packages.BoostGeometryUtils)
- perlPackages.BoostGeometryUtils.devdoc (perl5Packages.BoostGeometryUtils.devdoc)
- perlPackages.CryptOpenSSLAES (perl5Packages.CryptOpenSSLAES)
- perlPackages.CryptOpenSSLAES.devdoc (perl5Packages.CryptOpenSSLAES.devdoc)
- perlPackages.CryptRandom (perl5Packages.CryptRandom)
- perlPackages.CryptRandom.devdoc (perl5Packages.CryptRandom.devdoc)
- perlPackages.MathPari (perl5Packages.MathPari)
- perlPackages.MathPari.devdoc (perl5Packages.MathPari.devdoc)
- perlPackages.NetPing (perl5Packages.NetPing)
- perlPackages.NetPing.devdoc (perl5Packages.NetPing.devdoc)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- postgrey

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- glpi-agent
- perlPackages.BerkeleyDB (perl5Packages.BerkeleyDB)
- perlPackages.BerkeleyDB.devdoc (perl5Packages.BerkeleyDB.devdoc)
- perlPackages.BoostGeometryUtils (perl5Packages.BoostGeometryUtils)
- perlPackages.BoostGeometryUtils.devdoc (perl5Packages.BoostGeometryUtils.devdoc)
- perlPackages.CryptOpenSSLAES (perl5Packages.CryptOpenSSLAES)
- perlPackages.CryptOpenSSLAES.devdoc (perl5Packages.CryptOpenSSLAES.devdoc)
- perlPackages.CryptRandom (perl5Packages.CryptRandom)
- perlPackages.CryptRandom.devdoc (perl5Packages.CryptRandom.devdoc)
- perlPackages.MathPari (perl5Packages.MathPari)
- perlPackages.MathPari.devdoc (perl5Packages.MathPari.devdoc)
- perlPackages.NetPing (perl5Packages.NetPing)
- perlPackages.NetPing.devdoc (perl5Packages.NetPing.devdoc)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- postgrey

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 13 packages built:

- perlPackages.BerkeleyDB (perl5Packages.BerkeleyDB)
- perlPackages.BerkeleyDB.devdoc (perl5Packages.BerkeleyDB.devdoc)
- perlPackages.BoostGeometryUtils (perl5Packages.BoostGeometryUtils)
- perlPackages.BoostGeometryUtils.devdoc (perl5Packages.BoostGeometryUtils.devdoc)
- perlPackages.CryptOpenSSLAES (perl5Packages.CryptOpenSSLAES)
- perlPackages.CryptOpenSSLAES.devdoc (perl5Packages.CryptOpenSSLAES.devdoc)
- perlPackages.CryptRandom (perl5Packages.CryptRandom)
- perlPackages.CryptRandom.devdoc (perl5Packages.CryptRandom.devdoc)
- perlPackages.MathPari (perl5Packages.MathPari)
- perlPackages.MathPari.devdoc (perl5Packages.MathPari.devdoc)
- perlPackages.NetPing (perl5Packages.NetPing)
- perlPackages.NetPing.devdoc (perl5Packages.NetPing.devdoc)
- perlPackages.libapreq2 (perl5Packages.libapreq2)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 13 packages built:

- perlPackages.BerkeleyDB (perl5Packages.BerkeleyDB)
- perlPackages.BerkeleyDB.devdoc (perl5Packages.BerkeleyDB.devdoc)
- perlPackages.BoostGeometryUtils (perl5Packages.BoostGeometryUtils)
- perlPackages.BoostGeometryUtils.devdoc (perl5Packages.BoostGeometryUtils.devdoc)
- perlPackages.CryptOpenSSLAES (perl5Packages.CryptOpenSSLAES)
- perlPackages.CryptOpenSSLAES.devdoc (perl5Packages.CryptOpenSSLAES.devdoc)
- perlPackages.CryptRandom (perl5Packages.CryptRandom)
- perlPackages.CryptRandom.devdoc (perl5Packages.CryptRandom.devdoc)
- perlPackages.MathPari (perl5Packages.MathPari)
- perlPackages.MathPari.devdoc (perl5Packages.MathPari.devdoc)
- perlPackages.NetPing (perl5Packages.NetPing)
- perlPackages.NetPing.devdoc (perl5Packages.NetPing.devdoc)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
