From: "Prathik" <prathik94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add withinboredom
Date: Mon, 26 Oct 2026 18:21:00 +0000
Message-ID: <579327.patch.eda2ab702af8@nixpkgs.nixlore.dev>
In-Reply-To: <579327@nixpkgs.nixlore.dev>
References: <579327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579327/commits/eda2ab702af8ead53512e777c8e86d9d62c62458
X-GitHub-Login: pk82869
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0ddd72dbbb19..2dca2c1496a9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -31917,6 +31917,12 @@
     githubId = 36118348;
     keys = [ { fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE"; } ];
   };
+  withinboredom = {
+    name = "Rob Landers";
+    email = "landers.robert@gmail.com";
+    github = "withinboredom";
+    githubId = 1883296;
+  };
   WitteShadovv = {
     name = "WitteShadovv";
     email = "contact@witteshadovv.dev";
