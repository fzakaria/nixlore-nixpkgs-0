From: "neo" <emindemir1541@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add by-architect
Date: Fri, 09 Oct 2026 11:57:05 +0000
Message-ID: <572100.patch.b6b89cff01ed@nixpkgs.nixlore.dev>
In-Reply-To: <572100@nixpkgs.nixlore.dev>
References: <572100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572100/commits/b6b89cff01ed6c833de19743081f4859b4b0b8a0
X-GitHub-Login: by-architect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4f48e5c3d72..17744e9b3ff6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4476,6 +4476,12 @@
     githubId = 61636;
     name = "Brad Langhorst";
   };
+  by-architect = {
+    name = "byarchitect";
+    email = "byarchitect@disroot.org";
+    github = "by-architect";
+    githubId = 94618987;
+  };
   bycEEE = {
     email = "bycEEE@gmail.com";
     github = "bycEEE";
