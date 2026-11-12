From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gerrit_3_14: 3.14.5 -> 3.14.6
Date: Thu, 12 Nov 2026 14:44:04 +0000
Message-ID: <587222.patch.2fed65f8c187@nixpkgs.nixlore.dev>
In-Reply-To: <587222@nixpkgs.nixlore.dev>
References: <587222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587222/commits/2fed65f8c187a1ddb3f1a72231cdc5b56531347e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/3_14.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/3_14.nix b/pkgs/by-name/ge/gerrit/3_14.nix
index 1999f1cb9c3e..e34598847968 100644
--- a/pkgs/by-name/ge/gerrit/3_14.nix
+++ b/pkgs/by-name/ge/gerrit/3_14.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.14.5";
-  hash = "sha256-MR+iSyEmpsPvDfZmnKy6niOxW4g0aOrCQuiXLSPugxY=";
+  version = "3.14.6";
+  hash = "sha256-XbU3ojH3+2r1RJ/PejTELEvaLKDFyKdSeIaC1Sl8eA4=";
 }
