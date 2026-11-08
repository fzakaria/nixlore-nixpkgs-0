From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [haskell-updates] haskell.packages.ghc9125: 9.12.4.20260713 -> 9.12.4.20261102
Date: Sun, 08 Nov 2026 22:19:43 +0000
Message-ID: <585146.patch.14db059e5f55@nixpkgs.nixlore.dev>
In-Reply-To: <585146@nixpkgs.nixlore.dev>
References: <585146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585146/commits/14db059e5f551b20ab89b8e76dc0aa7827a97f11
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.12.5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.12.5.nix b/pkgs/development/compilers/ghc/9.12.5.nix
index 14cc545f087f..a1cc0283ab8f 100644
--- a/pkgs/development/compilers/ghc/9.12.5.nix
+++ b/pkgs/development/compilers/ghc/9.12.5.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.12.4.20260713";
-  url = "https://downloads.haskell.org/~ghc/9.12.5-rc3/ghc-9.12.4.20260713-src.tar.gz";
-  sha256 = "cc77cff2014dd99c16c9f311f7558d9a11aa3c3a2dee47425b109c3dac35338c";
+  version = "9.12.4.20261102";
+  url = "https://downloads.haskell.org/~ghc/9.12.5-rc4/ghc-9.12.4.20261102-src.tar.gz";
+  sha256 = "sha256-niaQvDc3SV+rjC0vZQ7zCzhS8XtjWcausVimopPjEeA";
 }
