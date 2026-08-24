From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-unpacker: 0.11-unstable-2021-09-06 -> 0.11
Date: Mon, 24 Aug 2026 09:26:09 +0000
Message-ID: <555997.patch.5f64f4eb038d@nixpkgs.nixlore.dev>
In-Reply-To: <555997@nixpkgs.nixlore.dev>
References: <555997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555997/commits/5f64f4eb038d0bd06d5e664c42a4966ef61ae24e
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-unpacker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arc-unpacker/package.nix b/pkgs/by-name/ar/arc-unpacker/package.nix
index 5b618adedfec..83c7dafa67a2 100644
--- a/pkgs/by-name/ar/arc-unpacker/package.nix
+++ b/pkgs/by-name/ar/arc-unpacker/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation {
   pname = "arc-unpacker";
-  version = "0.11-unstable-2021-09-06";
+  version = "0.11";
 
   strictDeps = true;
   __structuredAttrs = true;
