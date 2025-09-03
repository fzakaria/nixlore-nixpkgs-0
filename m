From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruijn: 0-unstable-2025-06-23 -> 0-unstable-2025-09-02
Date: Wed, 03 Sep 2025 13:10:11 +0000
Message-ID: <439853.patch.f7d3937d926d@nixpkgs.nixlore.dev>
In-Reply-To: <439853@nixpkgs.nixlore.dev>
References: <439853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439853/commits/f7d3937d926dcafa2ed1f801df47ea447e3d7241
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/marvinborner/bruijn/compare/d60ad52f135370635db3a2db3363005670af14b8...512c4a517002f7d85838cef7e64ec1eb52f4dfa4
---
 pkgs/by-name/br/bruijn/generated.nix | 4 ++--
 pkgs/by-name/br/bruijn/version.txt   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/bruijn/generated.nix b/pkgs/by-name/br/bruijn/generated.nix
index cd95e0dca2a7..d9625bd869e4 100644
--- a/pkgs/by-name/br/bruijn/generated.nix
+++ b/pkgs/by-name/br/bruijn/generated.nix
@@ -24,8 +24,8 @@ mkDerivation {
   pname = "bruijn";
   version = "0.1.0.0";
   src = fetchzip {
-    url = "https://github.com/marvinborner/bruijn/archive/d60ad52f135370635db3a2db3363005670af14b8.tar.gz";
-    sha256 = "182v56vc71467q8x7bp83ch6wp3kv5wgxrm53l2vvnvfqyqswpi2";
+    url = "https://github.com/marvinborner/bruijn/archive/512c4a517002f7d85838cef7e64ec1eb52f4dfa4.tar.gz";
+    sha256 = "1xxmq5pij82vmivmf77chngb8w0n8d6n3497fadglr153byljih5";
   };
   isLibrary = true;
   isExecutable = true;
diff --git a/pkgs/by-name/br/bruijn/version.txt b/pkgs/by-name/br/bruijn/version.txt
index 8bac9139bd76..a246041b7cff 100644
--- a/pkgs/by-name/br/bruijn/version.txt
+++ b/pkgs/by-name/br/bruijn/version.txt
@@ -1 +1 @@
-0-unstable-2025-06-23
+0-unstable-2025-09-02
