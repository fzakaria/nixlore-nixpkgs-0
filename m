From: "Ryan Grant" <grantrm@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add theconcierge
Date: Fri, 23 Jan 2026 05:07:35 +0000
Message-ID: <482926.patch.ae62462a0224@nixpkgs.nixlore.dev>
In-Reply-To: <482926@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926/commits/ae62462a02246f7dc1e8b1974304e0b09dcded48
X-GitHub-Login: TheConcierge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 68df7f46738a..f3ae7970766b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26189,6 +26189,12 @@
     githubId = 18369995;
     keys = [ { fingerprint = "3D8C A43C FBA2 5D28 0196  19F0 AB11 0475 B417 291D"; } ];
   };
+  theconcierge = {
+    name = "TheConcierge";
+    email = "therealconcierge@proton.me";
+    github = "TheConcierge";
+    githubId = 10949861;
+  };
   thedavidmeister = {
     email = "thedavidmeister@gmail.com";
     github = "thedavidmeister";
