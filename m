From: "Daniel Minks" <danielminks1230@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add minksd
Date: Thu, 21 May 2026 22:57:13 +0000
Message-ID: <522828.patch.247438c9f2ec@nixpkgs.nixlore.dev>
In-Reply-To: <522828@nixpkgs.nixlore.dev>
References: <522828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522828/commits/247438c9f2ecb8a1e582d89aee92ca5887596853
X-GitHub-Login: minksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e37ff00cb911..533e86aed730 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18133,6 +18133,12 @@
     githubId = 20436235;
     name = "Billy Zaelani Malik";
   };
+  minksd = {
+    email = "danielminks1230@gmail.com";
+    github = "minksd";
+    githubId = 157417909;
+    name = "Daniel Minks";
+  };
   mio = {
     name = "Mio";
     email = "mio@mio19.uk";
