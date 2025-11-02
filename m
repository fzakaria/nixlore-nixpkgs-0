From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alisthelper: 0.2.0-unstable-2026-03-13 -> beta-unstable-2026-03-13
Date: Sun, 02 Nov 2025 17:51:36 +0000
Message-ID: <457861.patch.671577a282f2@nixpkgs.nixlore.dev>
In-Reply-To: <457861@nixpkgs.nixlore.dev>
References: <457861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457861/commits/671577a282f2d7b9f930f4a3ae4eac04b1c07c43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alisthelper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alisthelper/package.nix b/pkgs/by-name/al/alisthelper/package.nix
index 0e79e0f962c0..849d3fac8467 100644
--- a/pkgs/by-name/al/alisthelper/package.nix
+++ b/pkgs/by-name/al/alisthelper/package.nix
@@ -14,7 +14,7 @@
 
 flutter341.buildFlutterApplication (finalAttrs: {
   pname = "alisthelper";
-  version = "0.2.0-unstable-2026-03-13";
+  version = "beta-unstable-2026-03-13";
 
   src = fetchFromGitHub {
     owner = "Xmarmalade";
