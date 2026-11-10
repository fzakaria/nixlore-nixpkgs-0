From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wlroots_0_20: 0.20.0 -> 0.20.1
Date: Tue, 10 Nov 2026 08:29:10 +0000
Message-ID: <585997.patch.0b59ec7db088@nixpkgs.nixlore.dev>
In-Reply-To: <585997@nixpkgs.nixlore.dev>
References: <585997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585997/commits/0b59ec7db08806e59be405c6600f31a71c50c4d3
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/wlroots/wlroots/-/compare/0.20.0...0.20.1

Changelog: https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/0.20.1
(cherry picked from commit 870e80f0b41cc13d82f9678f499ef738c1980009)
---
 pkgs/development/libraries/wlroots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 2970b864faa2..c6090a770a7a 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -168,7 +168,7 @@ in
   };
 
   wlroots_0_20 = generic {
-    version = "0.20.0";
-    hash = "sha256-hVJlJiJK6+9RkgkmQzUzb8ypVMqsNhbQG6KfeCvxtb0=";
+    version = "0.20.1";
+    hash = "sha256-uuc1dn13FXvFSBvE3+QOi35rLJZmWIUst64oaXGdPFk=";
   };
 }
