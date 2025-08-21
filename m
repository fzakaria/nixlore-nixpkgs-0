From: "Jakub Szturomski" <szturomski@jakub.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add nxm
Date: Thu, 21 Aug 2025 13:29:25 +0000
Message-ID: <435575.patch.30c7e949b228@nixpkgs.nixlore.dev>
In-Reply-To: <435575@nixpkgs.nixlore.dev>
References: <435575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435575/commits/30c7e949b2287461625d9bbcec9577e0bbece5bb
X-GitHub-Login: nxm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c35b954e2c7f..d3f6a2473a2d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18995,6 +18995,12 @@
     githubId = 1348;
     name = "Nate Smith";
   };
+  nxm = {
+    email = "szturomski@jakub.app";
+    name = "Jakub Szturomski";
+    github = "nxm";
+    githubId = 22380073;
+  };
   nyabinary = {
     name = "Niko Cantero";
     email = "nyanbinary@keemail.me";
