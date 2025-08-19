From: "Clover Ison" <clover@isons.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: Update pyrotelekinetic
Date: Tue, 19 Aug 2025 16:55:28 +0000
Message-ID: <435044.patch.13d52457bc93@nixpkgs.nixlore.dev>
In-Reply-To: <435044@nixpkgs.nixlore.dev>
References: <435044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435044/commits/13d52457bc93720f6a406d1e72d4c56fdd1d31f2
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating my entry so my name and email match my git config. I have
removed my gpg key because I now sign commits with my ssh key instead.
---
 maintainers/maintainer-list.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 388a3a8a1332..bb7100174063 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20815,11 +20815,10 @@
     githubId = 7279609;
   };
   pyrotelekinetic = {
-    name = "Clover";
-    email = "carter@isons.org";
+    name = "Clover Ison";
+    email = "clover@isons.org";
     github = "pyrotelekinetic";
     githubId = 29682759;
-    keys = [ { fingerprint = "5963 78DB 25AA 608D 2743  D466 5D6A D9AE 71B3 F983"; } ];
   };
   pyrox0 = {
     name = "Pyrox";
