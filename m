From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerrit_3_12: 3.12.11 -> 3.12.12
Date: Fri, 13 Nov 2026 19:01:57 +0000
Message-ID: <587803.patch.ec30b2f0563d@nixpkgs.nixlore.dev>
In-Reply-To: <587803@nixpkgs.nixlore.dev>
References: <587803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587803/commits/ec30b2f0563dac7e2923650f09074cbc0a5e93f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerrit/3_12.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/3_12.nix b/pkgs/by-name/ge/gerrit/3_12.nix
index 5ae966a32e0f..b317df685b0e 100644
--- a/pkgs/by-name/ge/gerrit/3_12.nix
+++ b/pkgs/by-name/ge/gerrit/3_12.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.12.11";
-  hash = "sha256-ZBr9Av6SJgAZNdzZl/qXK8+iQFDbhzv+D/mrM9A1Oo0=";
+  version = "3.12.12";
+  hash = "sha256-om6DNyEKAQ1OOLquCx4snGskvJZPszJJ0GAirg+OPj4=";
 }
