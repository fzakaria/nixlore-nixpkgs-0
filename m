From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmonad-log: 0.1.0-unstable-2024-06-14 -> 0.1.0
Date: Wed, 19 Aug 2026 11:52:18 +0000
Message-ID: <554265.patch.69abba569074@nixpkgs.nixlore.dev>
In-Reply-To: <554265@nixpkgs.nixlore.dev>
References: <554265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554265/commits/69abba569074361c9d98d8f5b6df24043fb39cb5
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmonad-log/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmonad-log/package.nix b/pkgs/by-name/xm/xmonad-log/package.nix
index 473705ba6020..624a5ad99a70 100644
--- a/pkgs/by-name/xm/xmonad-log/package.nix
+++ b/pkgs/by-name/xm/xmonad-log/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "xmonad-log";
-  version = "0.1.0-unstable-2024-06-14";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "xintron";
