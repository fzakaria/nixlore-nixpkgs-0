From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gerrit_3_12: 3.12.9 -> 3.12.11
Date: Wed, 23 Sep 2026 20:38:19 +0000
Message-ID: <566316.patch.5b9951cef38f@nixpkgs.nixlore.dev>
In-Reply-To: <566316@nixpkgs.nixlore.dev>
References: <566316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566316/commits/5b9951cef38f96a7e42ce22ecd114206e2096a36
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/3_12.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/3_12.nix b/pkgs/by-name/ge/gerrit/3_12.nix
index ba29a8965a1c..5ae966a32e0f 100644
--- a/pkgs/by-name/ge/gerrit/3_12.nix
+++ b/pkgs/by-name/ge/gerrit/3_12.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.12.9";
-  hash = "sha256-iSMxBrJ+M3/I+X3dxBOUHmcEQ0VqLjq38mUJuII3hUY=";
+  version = "3.12.11";
+  hash = "sha256-ZBr9Av6SJgAZNdzZl/qXK8+iQFDbhzv+D/mrM9A1Oo0=";
 }
