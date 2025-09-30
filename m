From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruijn: 0-unstable-2025-09-24 -> 0-unstable-2025-09-28
Date: Tue, 30 Sep 2025 06:08:29 +0000
Message-ID: <447387.patch.2afcc9abe846@nixpkgs.nixlore.dev>
In-Reply-To: <447387@nixpkgs.nixlore.dev>
References: <447387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447387/commits/2afcc9abe846c1bdbd56ada1f36fe8024c7cdc97
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/marvinborner/bruijn/compare/7d37a689cebcfa81821455ea7779a8052f7e1ab1...31ba54046e33618905fc99e0b079bd3aa2594284
---
 pkgs/by-name/br/bruijn/generated.nix | 4 ++--
 pkgs/by-name/br/bruijn/version.txt   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/bruijn/generated.nix b/pkgs/by-name/br/bruijn/generated.nix
index eba1560b1bd5..6dce2ef52efd 100644
--- a/pkgs/by-name/br/bruijn/generated.nix
+++ b/pkgs/by-name/br/bruijn/generated.nix
@@ -24,8 +24,8 @@ mkDerivation {
   pname = "bruijn";
   version = "0.1.0.0";
   src = fetchzip {
-    url = "https://github.com/marvinborner/bruijn/archive/7d37a689cebcfa81821455ea7779a8052f7e1ab1.tar.gz";
-    sha256 = "06rjlvwfyc2czc09r5sw9xiajlgpd1cma8qqj7v5af8dc1x1jxx5";
+    url = "https://github.com/marvinborner/bruijn/archive/31ba54046e33618905fc99e0b079bd3aa2594284.tar.gz";
+    sha256 = "11b3i32y36i29haym4agn1pgik20byldihgs2qsi5p7vy17z0a78";
   };
   isLibrary = true;
   isExecutable = true;
diff --git a/pkgs/by-name/br/bruijn/version.txt b/pkgs/by-name/br/bruijn/version.txt
index 98475c8a42d8..758d57bf33ac 100644
--- a/pkgs/by-name/br/bruijn/version.txt
+++ b/pkgs/by-name/br/bruijn/version.txt
@@ -1 +1 @@
-0-unstable-2025-09-24
+0-unstable-2025-09-28
