From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] broadcast-box: 0-unstable-2025-06-04 -> 2.0.2
Date: Tue, 25 Aug 2026 18:59:33 +0000
Message-ID: <556493.patch.14ca6744f31e@nixpkgs.nixlore.dev>
In-Reply-To: <556493@nixpkgs.nixlore.dev>
References: <556493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556493/commits/14ca6744f31e362f23ce9bcdf63ba70a322a0333
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broadcast-box/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/broadcast-box/package.nix b/pkgs/by-name/br/broadcast-box/package.nix
index a176bb35c510..3bfbb92f1f5c 100644
--- a/pkgs/by-name/br/broadcast-box/package.nix
+++ b/pkgs/by-name/br/broadcast-box/package.nix
@@ -7,7 +7,7 @@
 }:
 let
   name = "broadcast-box";
-  version = "0-unstable-2025-06-04";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     repo = "broadcast-box";
