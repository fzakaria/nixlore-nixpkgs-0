From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] credspy: 1.0.0-unstable-2026-06-22 -> 1.1.1
Date: Tue, 14 Jul 2026 08:05:35 +0000
Message-ID: <541726.patch.a293670dee86@nixpkgs.nixlore.dev>
In-Reply-To: <541726@nixpkgs.nixlore.dev>
References: <541726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541726/commits/a293670dee86e699c12e103e26aabd7655f49d85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/credspy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/credspy/package.nix b/pkgs/by-name/cr/credspy/package.nix
index f964103921ab..90bbe1b3fc11 100644
--- a/pkgs/by-name/cr/credspy/package.nix
+++ b/pkgs/by-name/cr/credspy/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "credspy";
-  version = "1.0.0-unstable-2026-06-22";
+  version = "1.1.1";
   pyproject = true;
 
   __structuredAttrs = true;
