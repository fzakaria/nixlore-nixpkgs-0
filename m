From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add sheeeng
Date: Thu, 29 Jan 2026 20:45:36 +0000
Message-ID: <485129.patch.c5ad76fb4846@nixpkgs.nixlore.dev>
In-Reply-To: <485129@nixpkgs.nixlore.dev>
References: <485129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485129/commits/c5ad76fb4846922ed0b05cb7624c880553c84222
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8c830f754dd0..07de43dc3e28 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24158,6 +24158,14 @@
     githubId = 6292;
     name = "Andrey Petrov";
   };
+  sheeeng = {
+    email = "leonard.sheng.sheng.lee@gmail.com";
+    github = "sheeeng";
+    githubId = 305414;
+    keys = [ { fingerprint = "444E 47CF 8B37 E775 83B2  4F15 0CDB E529 04CA 3543"; } ];
+    matrix = "@sheeeng:matrix.org";
+    name = "Leonard Sheng Sheng Lee";
+  };
   sheepforce = {
     email = "phillip.seeber@googlemail.com";
     github = "sheepforce";
