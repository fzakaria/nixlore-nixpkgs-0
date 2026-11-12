From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gerrit_3_13: 3.13.10 -> 3.13.11
Date: Thu, 12 Nov 2026 14:44:03 +0000
Message-ID: <587222.patch.470194074bc1@nixpkgs.nixlore.dev>
In-Reply-To: <587222@nixpkgs.nixlore.dev>
References: <587222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587222/commits/470194074bc124b5a10bf799fe08f68c568387a9
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/3_13.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/3_13.nix b/pkgs/by-name/ge/gerrit/3_13.nix
index 5a45682916ca..e07c57036682 100644
--- a/pkgs/by-name/ge/gerrit/3_13.nix
+++ b/pkgs/by-name/ge/gerrit/3_13.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.13.10";
-  hash = "sha256-Pn06NU4HxaqQ0lp6OGOz32FVFfFor9r1z/A1ewZqkpc=";
+  version = "3.13.11";
+  hash = "sha256-Ir32h/o5Zj8cuT+RX/MNc060Ek9rlKkcGU5UxjG7AuA=";
 }
