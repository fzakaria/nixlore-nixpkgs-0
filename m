From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skalibs: 2.15.1.0 -> 2.16.0.0
Date: Fri, 23 Oct 2026 10:24:35 +0000
Message-ID: <577749.patch.22e66b53aaea@nixpkgs.nixlore.dev>
In-Reply-To: <577749@nixpkgs.nixlore.dev>
References: <577749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577749/commits/22e66b53aaea6c0402b88e49c003b476be8601df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/skalibs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/skalibs/default.nix b/pkgs/development/skaware-packages/skalibs/default.nix
index 0fad540ea43b..e3ae9b8043fd 100644
--- a/pkgs/development/skaware-packages/skalibs/default.nix
+++ b/pkgs/development/skaware-packages/skalibs/default.nix
@@ -7,8 +7,8 @@
 
 skawarePackages.buildPackage {
   pname = "skalibs";
-  version = "2.15.1.0";
-  sha256 = "sha256-+ckF50k1xv6RHH40Tj6J1fvSAUwaBGULUksVzptWNdE=";
+  version = "2.16.0.0";
+  sha256 = "sha256-kKPe2pSkDX1qRJX+b+r5HAGF4EKNWcvRUKGkaHQSaao=";
 
   meta.description = "Set of general-purpose C programming libraries";
 
