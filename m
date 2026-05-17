From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: remove lightdiscord
Date: Sun, 17 May 2026 15:41:43 +0000
Message-ID: <521280.patch.6be25b2af895@nixpkgs.nixlore.dev>
In-Reply-To: <521280@nixpkgs.nixlore.dev>
References: <521280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521280/commits/6be25b2af8956f78a96f7f95a36bbe6a33148924
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e37ff00cb911..23e644083a55 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15595,12 +15595,6 @@
     githubId = 4312404;
     name = "Chris Rendle-Short";
   };
-  lightdiscord = {
-    email = "root@arnaud.sh";
-    github = "lightdiscord";
-    githubId = 24509182;
-    name = "Arnaud Pascal";
-  };
   lightquantum = {
     email = "self@lightquantum.me";
     github = "PhotonQuantum";
