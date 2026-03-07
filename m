From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] node-red: 4.1.2 -> 4.1.7
Date: Sat, 07 Mar 2026 20:58:13 +0000
Message-ID: <497694.patch.67cf2d0aa9e1@nixpkgs.nixlore.dev>
In-Reply-To: <497694@nixpkgs.nixlore.dev>
References: <497694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497694/commits/67cf2d0aa9e18ab013f38d86f25ef2e38df28774
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/node-red/node-red/blob/4.1.7/CHANGELOG.md
---
 pkgs/by-name/no/node-red/package-lock.json | 12000 -------------------
 pkgs/by-name/no/node-red/package.nix       |    13 +-
 pkgs/by-name/no/node-red/update.sh         |    21 -
 3 files changed, 6 insertions(+), 12028 deletions(-)
 delete mode 100644 pkgs/by-name/no/node-red/package-lock.json
 delete mode 100755 pkgs/by-name/no/node-red/update.sh

[nixlore: this patch is 521883 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/no/node-red/package-lock.json b/pkgs/by-name/no/node-red/package-lock.json
diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
diff --git a/pkgs/by-name/no/node-red/update.sh b/pkgs/by-name/no/node-red/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/67cf2d0aa9e18ab013f38d86f25ef2e38df28774.patch
