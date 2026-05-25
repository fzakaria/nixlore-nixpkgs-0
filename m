From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add yarn
Date: Mon, 25 May 2026 11:47:25 +0000
Message-ID: <523977.patch.1cb19ef4c825@nixpkgs.nixlore.dev>
In-Reply-To: <523977@nixpkgs.nixlore.dev>
References: <523977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523977/commits/1cb19ef4c8255bc87010a2a2cdd8a02117c84df5
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5e0214a6f96e..a0bf7ba71b2b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30263,6 +30263,12 @@
     github = "yarektyshchenko";
     githubId = 185304;
   };
+  yarn = {
+    name = "yarncat";
+    github = "yaaaarn";
+    githubId = 30006414;
+    email = "nix@yarncat.moe";
+  };
   yarny = {
     github = "Yarny0";
     githubId = 41838844;
