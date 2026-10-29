From: "Xela" <git@xela.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Maintainers: add xela-zone
Date: Thu, 29 Oct 2026 15:52:35 +0000
Message-ID: <580566.patch.618308d613c6@nixpkgs.nixlore.dev>
In-Reply-To: <580566@nixpkgs.nixlore.dev>
References: <580566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580566/commits/618308d613c6d2af3de1315dff2be71b0ef24aa4
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0c39cbc36c8f..ff621e5a7cf2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -32747,6 +32747,12 @@
     githubId = 36407913;
     name = "Uli Baum";
   };
+  xela-zone = {
+    name = "Xela";
+    github = "xela-zone";
+    githubId = 4016295;
+    email = "git@xela.zone";
+  };
   xelacodes = {
     name = "Alex";
     github = "itzTheMeow";
