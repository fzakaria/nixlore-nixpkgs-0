From: "Krishna Khong" <krishnakhong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluxer-bin: 2026.1120.163638 -> 2026.1206.41017
Date: Wed, 02 Dec 2026 12:07:19 +0000
Message-ID: <596577.patch.5c3f19dfeb02@nixpkgs.nixlore.dev>
In-Reply-To: <596577@nixpkgs.nixlore.dev>
References: <596577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596577/commits/5c3f19dfeb020286dc44354aa7dd3c275fd71187
X-GitHub-Login: cashewna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
index 11d05d59d012..515b020755c5 100644
--- a/pkgs/by-name/fl/fluxer-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-bin/package.nix
@@ -9,16 +9,16 @@
 
 let
   pname = "fluxer-bin";
-  version = "2026.1120.163638";
+  version = "2026.1206.41017";
 
   sources = {
     x86_64-linux = {
       arch = "x64";
-      hash = "sha256-SE/3fd9RWGVD2ZED0S69YOWinjGWFTunH6gYbM6AjLY=";
+      hash = "sha256-ITPctJfYit8gY6al/NiEZHQfD2d2fcqbOpz57QUh5Do=";
     };
     aarch64-linux = {
       arch = "arm64";
-      hash = "sha256-RXHlw0I4cCkH26UPGKcanfdRSS1zRMDp3YyjaLDzq3w=";
+      hash = "sha256-o2euLqeNabmgOiJRPvlEv+9EtUvuBhh6jQ30xeCoNwE=";
     };
   };
 
