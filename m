From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-of-theseus: 0-unstable-2023-11-25 -> 0.2.0
Date: Mon, 12 Oct 2026 00:47:49 +0000
Message-ID: <573034.patch.85262d51e4a3@nixpkgs.nixlore.dev>
In-Reply-To: <573034@nixpkgs.nixlore.dev>
References: <573034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573034/commits/85262d51e4a31159f5a705764e743ba97c8c5d9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-of-theseus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
index ec618d66e864..d0948e5ed354 100644
--- a/pkgs/by-name/gi/git-of-theseus/package.nix
+++ b/pkgs/by-name/gi/git-of-theseus/package.nix
@@ -5,7 +5,7 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "git-of-theseus";
-  version = "0-unstable-2023-11-25";
+  version = "0.2.0";
   pyproject = true;
   __structuredAttrs = true;
 
