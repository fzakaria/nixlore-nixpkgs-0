From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gerrit_3_14: 3.14.2 -> 3.14.4
Date: Wed, 23 Sep 2026 20:38:21 +0000
Message-ID: <566316.patch.17e9e61a21c8@nixpkgs.nixlore.dev>
In-Reply-To: <566316@nixpkgs.nixlore.dev>
References: <566316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566316/commits/17e9e61a21c847d0d8582f67b52acde0d0299659
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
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
