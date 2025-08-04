From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] glitchtip: 5.0.9 -> 5.1.0
Date: Mon, 04 Aug 2025 15:11:29 +0000
Message-ID: <430962.patch.3a9fd05d9dc9@nixpkgs.nixlore.dev>
In-Reply-To: <430962@nixpkgs.nixlore.dev>
References: <430962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430962/commits/3a9fd05d9dc984f35479d9524c1fabe06a0d2cb3
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v5.1.0/CHANGELOG
Diff: https://gitlab.com/glitchtip/glitchtip-backend/-/compare/v5.0.9...v5.1.0
Diff: https://gitlab.com/glitchtip/glitchtip-frontend/-/compare/v5.0.9...v5.1.0
---
 pkgs/by-name/gl/glitchtip/frontend.nix        |   10 +-
 pkgs/by-name/gl/glitchtip/package.nix         |    4 +-
 .../by-name/gl/glitchtip/update_esbuild.patch | 6764 -----------------
 3 files changed, 6 insertions(+), 6772 deletions(-)
 delete mode 100644 pkgs/by-name/gl/glitchtip/update_esbuild.patch

[nixlore: this patch is 274382 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
diff --git a/pkgs/by-name/gl/glitchtip/update_esbuild.patch b/pkgs/by-name/gl/glitchtip/update_esbuild.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/3a9fd05d9dc984f35479d9524c1fabe06a0d2cb3.patch
