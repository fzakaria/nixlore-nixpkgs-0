From: "Timo Schirmer" <timo.schirmerstein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add timoschirmer
Date: Mon, 02 Feb 2026 22:02:41 +0000
Message-ID: <486390.patch.3cf452003049@nixpkgs.nixlore.dev>
In-Reply-To: <486390@nixpkgs.nixlore.dev>
References: <486390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486390/commits/3cf452003049c3d09f1c80c578aaafa073155655
X-GitHub-Login: timoschirmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e168e7913842..7c3fc8674417 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26663,6 +26663,12 @@
     githubId = 174156;
     name = "timor";
   };
+  timoschirmer = {
+    name = "Timo";
+    github = "timoschirmer";
+    githubId = 97628241;
+    email = "nix@timoschirmer.de";
+  };
   timput = {
     email = "tim@timput.com";
     github = "TimPut";
