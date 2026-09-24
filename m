From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gerrit_3_12: 3.12.9 -> 3.12.11
Date: Thu, 24 Sep 2026 12:32:05 +0000
Message-ID: <566495.patch.76c317218280@nixpkgs.nixlore.dev>
In-Reply-To: <566495@nixpkgs.nixlore.dev>
References: <566495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566495/commits/76c317218280a55c6b78691b3d24594e60372876
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerrit/3_12.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/3_12.nix b/pkgs/by-name/ge/gerrit/3_12.nix
index ba29a8965a1c..5ae966a32e0f 100644
--- a/pkgs/by-name/ge/gerrit/3_12.nix
+++ b/pkgs/by-name/ge/gerrit/3_12.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.12.9";
-  hash = "sha256-iSMxBrJ+M3/I+X3dxBOUHmcEQ0VqLjq38mUJuII3hUY=";
+  version = "3.12.11";
+  hash = "sha256-ZBr9Av6SJgAZNdzZl/qXK8+iQFDbhzv+D/mrM9A1Oo0=";
 }
