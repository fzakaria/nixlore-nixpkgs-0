From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nezha-theme-admin: use upstream package-lock.json
Date: Sun, 06 Dec 2026 06:03:06 +0000
Message-ID: <598215.patch.afa17bab1c96@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/afa17bab1c9649ea7f54cc06d83667a37b66744e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/nezha-theme-admin/package-lock.json    | 6439 -----------------
 pkgs/by-name/ne/nezha-theme-admin/package.nix |   10 +-
 pkgs/by-name/ne/nezha-theme-admin/update.sh   |   25 -
 3 files changed, 3 insertions(+), 6471 deletions(-)
 delete mode 100644 pkgs/by-name/ne/nezha-theme-admin/package-lock.json
 delete mode 100755 pkgs/by-name/ne/nezha-theme-admin/update.sh

[nixlore: this patch is 274446 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
diff --git a/pkgs/by-name/ne/nezha-theme-admin/update.sh b/pkgs/by-name/ne/nezha-theme-admin/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/afa17bab1c9649ea7f54cc06d83667a37b66744e.patch
