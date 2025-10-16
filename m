From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vencord: add ryand56 to maintainers
Date: Thu, 16 Oct 2025 16:55:44 +0000
Message-ID: <452646.patch.7a6017a4fad7@nixpkgs.nixlore.dev>
In-Reply-To: <452646@nixpkgs.nixlore.dev>
References: <452646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452646/commits/7a6017a4fad7a60e0a3c3e84847dadd6e90a6426
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 574841142e2e2ad530ea5440f47ea505e3597c21)
---
 pkgs/by-name/ve/vencord/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 8622436ecedf..fd5ae8c7e16c 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
       Gliczy
       NotAShelf
       Scrumplex
+      ryand56
     ];
   };
 })
