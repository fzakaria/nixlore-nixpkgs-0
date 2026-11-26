From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxer-canary-bin: 2026.1113.191451 -> 2026.1205.230414
Date: Thu, 26 Nov 2026 05:07:45 +0000
Message-ID: <593444.patch.aadc6248e760@nixpkgs.nixlore.dev>
In-Reply-To: <593444@nixpkgs.nixlore.dev>
References: <593444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593444/commits/aadc6248e7606566a188f2039e019b13c53d51c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-canary-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
index c192a7971afa..0d469d8b244a 100644
--- a/pkgs/by-name/fl/fluxer-canary-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
@@ -8,16 +8,16 @@
 
 let
   pname = "fluxer-canary-bin";
-  version = "2026.1113.191451";
+  version = "2026.1205.230414";
 
   sources = {
     x86_64-linux = {
       arch = "x64";
-      hash = "sha256-vE1uS9h/pqN1af/1lh6RZkAQF0PWp1XwRhBSo8n5kUk=";
+      hash = "sha256-9MHzj5hVDQ3D4hxsSEKdX5y7BoinK/F0rMkJc6WWiQM=";
     };
     aarch64-linux = {
       arch = "arm64";
-      hash = "sha256-/ZtaWi+VmMle/rVwYaJVVUQH/iDuNJnxLDxETa1jjb4=";
+      hash = "sha256-b9+YwqvajxZL95rIObjrJ20q/r6MUBRMqcfI5iuzwyQ=";
     };
   };
 
