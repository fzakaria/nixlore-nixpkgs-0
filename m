From: "Lennart Oldenburg" <hello@lennartoldenburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add numbleroot, update metalmatze
Date: Mon, 16 Feb 2026 17:05:28 +0000
Message-ID: <491097.patch.6950de3c80dc@nixpkgs.nixlore.dev>
In-Reply-To: <491097@nixpkgs.nixlore.dev>
References: <491097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491097/commits/6950de3c80dcb949140ff309a6c780c6d02e9c7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matthias Loibl <mail@matthiasloibl.com>
Co-authored-by: Lennart Oldenburg <hello@lennartoldenburg.de>
(cherry picked from commit db670f8df73cc77c6a5264ef1da1b3358bd2301f)
---
 maintainers/maintainer-list.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 94231132993d..bf48930a8c0a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16902,7 +16902,7 @@
     githubId = 22659757;
   };
   metalmatze = {
-    email = "matthias.loibl@polarsignals.com";
+    email = "mail@matthiasloibl.com";
     name = "Matthias Loibl";
     github = "metalmatze";
     githubId = 872251;
@@ -19259,6 +19259,12 @@
     github = "nullishamy";
     githubId = 99221043;
   };
+  numbleroot = {
+    email = "hello@lennartoldenburg.de";
+    name = "Lennart Oldenburg";
+    github = "numbleroot";
+    githubId = 1864826;
+  };
   numinit = {
     email = "me+nixpkgs@numin.it";
     name = "Morgan Jones";
