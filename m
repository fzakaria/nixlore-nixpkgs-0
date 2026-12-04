From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.compiler.ghcHEAD: 10.1.20260810 -> 10.1.20261114
Date: Fri, 04 Dec 2026 06:45:58 +0000
Message-ID: <597366.patch.bd722b283ac8@nixpkgs.nixlore.dev>
In-Reply-To: <597366@nixpkgs.nixlore.dev>
References: <597366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597366/commits/bd722b283ac8222d3ae2fbc087ec8acab3b0f871
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 628dc4f4c117..c75aeeaf10e1 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "10.1.20260810";
-  rev = "556db2f32f59ec2d3b1c225d24d677c60a695e3f";
-  sha256 = "sha256-lB4udTc9hQZEnldmvpllDkCtUVte65/ZMhZd7rf5xOY=";
+  version = "10.1.20261114";
+  rev = "8067c2f9b77435a6572c01c306ba3ead867c63e5";
+  sha256 = "sha256-KKtoNYZhuHlLY5/CzGbM3dQ2o0CFaMmebZWYWH5sXyM=";
 }
