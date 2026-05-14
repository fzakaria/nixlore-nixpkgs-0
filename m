From: "William Artero" <git@artero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add wwmoraes
Date: Thu, 14 May 2026 16:13:13 +0000
Message-ID: <520140.patch.b97d1009596f@nixpkgs.nixlore.dev>
In-Reply-To: <520140@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140/commits/b97d1009596f28ca1b049546d84b454b4bdb7dcc
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a8d6c65ff966..c7d072fe28fb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29893,6 +29893,14 @@
     github = "wuyoli";
     githubId = 104238274;
   };
+  wwmoraes = {
+    email = "nixpkgs@artero.dev";
+    github = "wwmoraes";
+    githubId = 682095;
+    keys = [ { fingerprint = "32B4 330B 1B66 828E 4A96  9EEB EED9 9464 5D7C 9BDE"; } ];
+    matrix = "@wwmoraes:hachyderm.io";
+    name = "William Artero";
+  };
   wykurz = {
     email = "wykurz@gmail.com";
     github = "wykurz";
