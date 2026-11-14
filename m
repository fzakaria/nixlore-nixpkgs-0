From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] fluxer-canary-bin: 2026.1113.44516 -> 2026.1113.191451
Date: Sat, 14 Nov 2026 01:43:38 +0000
Message-ID: <587931.patch.bd455f6f0ed0@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/bd455f6f0ed08f3da9d6943774bf7ac80deab36a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-canary-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
index c02c45b042df..c192a7971afa 100644
--- a/pkgs/by-name/fl/fluxer-canary-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
@@ -8,16 +8,16 @@
 
 let
   pname = "fluxer-canary-bin";
-  version = "2026.1113.44516";
+  version = "2026.1113.191451";
 
   sources = {
     x86_64-linux = {
       arch = "x64";
-      hash = "sha256-Y779nmtqoTr4U5qoMT8u9EGqiSFFJVxO9WNWSmLuVrg=";
+      hash = "sha256-vE1uS9h/pqN1af/1lh6RZkAQF0PWp1XwRhBSo8n5kUk=";
     };
     aarch64-linux = {
       arch = "arm64";
-      hash = "sha256-+Y3uppMEjf8cMND5z/nKv1EcYa6MSAfsKGVhOjFbO6Q=";
+      hash = "sha256-/ZtaWi+VmMle/rVwYaJVVUQH/iDuNJnxLDxETa1jjb4=";
     };
   };
 
