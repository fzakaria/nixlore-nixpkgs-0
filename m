From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gerrit: 3.14.2 -> 3.14.4
Date: Thu, 24 Sep 2026 12:32:03 +0000
Message-ID: <566495.patch.7d1825f207f2@nixpkgs.nixlore.dev>
In-Reply-To: <566495@nixpkgs.nixlore.dev>
References: <566495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566495/commits/7d1825f207f25842544e89ab6483df41ec800ecf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gerrit/3_14.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/3_14.nix b/pkgs/by-name/ge/gerrit/3_14.nix
index def281e86922..9e7df0c8136f 100644
--- a/pkgs/by-name/ge/gerrit/3_14.nix
+++ b/pkgs/by-name/ge/gerrit/3_14.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.14.2";
-  hash = "sha256-OuM96W9++2QKD2O2IwkzDjmBaC9Ej/6ReHY/Rwujuno=";
+  version = "3.14.4";
+  hash = "sha256-+sAGXBQlkEFKMe4Tf0yfZo5Sdm1MEUxOtXA3rfSNRqc=";
 }
