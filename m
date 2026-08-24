From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arguments: 1.4.60-unstable-2023-01-18 -> release-0.20.10
Date: Mon, 24 Aug 2026 09:48:24 +0000
Message-ID: <556013.patch.a188a33ffdc8@nixpkgs.nixlore.dev>
In-Reply-To: <556013@nixpkgs.nixlore.dev>
References: <556013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556013/commits/a188a33ffdc83211e3299dc058eb2a5c5d8d93cc
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arguments/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arguments/package.nix b/pkgs/by-name/ar/arguments/package.nix
index 178aa5ed89ec..4298d68e3f03 100644
--- a/pkgs/by-name/ar/arguments/package.nix
+++ b/pkgs/by-name/ar/arguments/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "arguments";
-  version = "1.4.60-unstable-2023-01-18";
+  version = "release-0.20.10";
 
   src = fetchFromGitHub {
     owner = "BIC-MNI";
