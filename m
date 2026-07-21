From: "vitto4" <128498605+vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scholarsome: init at 1.2.0-unstable-2024-07-24
Date: Tue, 21 Jul 2026 09:29:38 +0000
Message-ID: <544112.patch.0a4827039cdf@nixpkgs.nixlore.dev>
In-Reply-To: <544112@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112/commits/0a4827039cdf331168065fa347c9ffa9e53d3ea1
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-scripts-disable-husky.patch          |    12 +
 .../scholarsome/0002-package-json-deps.patch  |    24 +
 .../scholarsome/0003-api-spec-and-exit.patch  |    54 +
 .../sc/scholarsome/package-lock-fixed.json    | 33821 ++++++++++++++++
 pkgs/by-name/sc/scholarsome/package.nix       |   135 +
 .../0001-prisma-rustc-ambiguous-name.patch    |    21 +
 .../prisma-engines_4/prisma-engines_4.nix     |    78 +
 7 files changed, 34145 insertions(+)
 create mode 100644 pkgs/by-name/sc/scholarsome/0001-scripts-disable-husky.patch
 create mode 100644 pkgs/by-name/sc/scholarsome/0002-package-json-deps.patch
 create mode 100644 pkgs/by-name/sc/scholarsome/0003-api-spec-and-exit.patch
 create mode 100644 pkgs/by-name/sc/scholarsome/package-lock-fixed.json
 create mode 100644 pkgs/by-name/sc/scholarsome/package.nix
 create mode 100644 pkgs/by-name/sc/scholarsome/prisma-engines_4/0001-prisma-rustc-ambiguous-name.patch
 create mode 100644 pkgs/by-name/sc/scholarsome/prisma-engines_4/prisma-engines_4.nix

[nixlore: this patch is 1349211 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/sc/scholarsome/0001-scripts-disable-husky.patch b/pkgs/by-name/sc/scholarsome/0001-scripts-disable-husky.patch
diff --git a/pkgs/by-name/sc/scholarsome/0002-package-json-deps.patch b/pkgs/by-name/sc/scholarsome/0002-package-json-deps.patch
diff --git a/pkgs/by-name/sc/scholarsome/0003-api-spec-and-exit.patch b/pkgs/by-name/sc/scholarsome/0003-api-spec-and-exit.patch
diff --git a/pkgs/by-name/sc/scholarsome/package-lock-fixed.json b/pkgs/by-name/sc/scholarsome/package-lock-fixed.json
diff --git a/pkgs/by-name/sc/scholarsome/package.nix b/pkgs/by-name/sc/scholarsome/package.nix
diff --git a/pkgs/by-name/sc/scholarsome/prisma-engines_4/0001-prisma-rustc-ambiguous-name.patch b/pkgs/by-name/sc/scholarsome/prisma-engines_4/0001-prisma-rustc-ambiguous-name.patch
diff --git a/pkgs/by-name/sc/scholarsome/prisma-engines_4/prisma-engines_4.nix b/pkgs/by-name/sc/scholarsome/prisma-engines_4/prisma-engines_4.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0a4827039cdf331168065fa347c9ffa9e53d3ea1.patch
