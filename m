From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itk: 5.4.6 -> 5.4.7
Date: Mon, 26 Oct 2026 00:00:34 +0000
Message-ID: <579024.patch.4e1c27052703@nixpkgs.nixlore.dev>
In-Reply-To: <579024@nixpkgs.nixlore.dev>
References: <579024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579024/commits/4e1c270527030decca1950890c1abe31ec30eb2b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/5.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/itk/5.x.nix b/pkgs/development/libraries/itk/5.x.nix
index 36e236d7ad12..5d3ed809f563 100644
--- a/pkgs/development/libraries/itk/5.x.nix
+++ b/pkgs/development/libraries/itk/5.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix rec {
-  version = "5.4.6";
+  version = "5.4.7";
   tag = "v${version}";
-  sourceSha256 = "sha256-2riqX1H+h6710roYqa4iP/dJCY/P55OCs/Aw9K+7D7w=";
+  sourceSha256 = "sha256-/6z0zI2mMw7NEEcPknU7fDq8OwZ6dZtzRK7jToFZl6s=";
 }
