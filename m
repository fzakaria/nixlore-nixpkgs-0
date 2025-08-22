From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc2538-bsl: 2.1-unstable-2025-03-28 -> 2.1
Date: Fri, 22 Aug 2025 10:13:03 +0000
Message-ID: <435842.patch.8117be240c88@nixpkgs.nixlore.dev>
In-Reply-To: <435842@nixpkgs.nixlore.dev>
References: <435842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435842/commits/8117be240c888cba89f46ce2413044004d18189e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc2538-bsl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cc2538-bsl/package.nix b/pkgs/by-name/cc/cc2538-bsl/package.nix
index 31a6adab489a..38a079e841d6 100644
--- a/pkgs/by-name/cc/cc2538-bsl/package.nix
+++ b/pkgs/by-name/cc/cc2538-bsl/package.nix
@@ -7,7 +7,7 @@
 let
   pypkgs = python3Packages;
 
-  version = "2.1-unstable-2025-03-28";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner = "JelmerT";
