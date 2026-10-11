From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: update grimmauld
Date: Sun, 11 Oct 2026 07:32:17 +0000
Message-ID: <572729.patch.947cdd756c35@nixpkgs.nixlore.dev>
In-Reply-To: <572729@nixpkgs.nixlore.dev>
References: <572729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572729/commits/947cdd756c3517fc3e63ad36544b1a867170c015
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change the email to my self-hosted one
- change matrix handle to my current homeserver
- change github handle
  - I changed my handle in github as I no longer felt comfortable with my old handle
  - rename of the entry on committer list will follow
---
 maintainers/maintainer-list.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 20f82df9919e..ff3b66bfbf2e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10922,10 +10922,10 @@
   };
   grimmauld = {
     name = "Sören Bender";
-    email = "soeren@benjos.de";
-    github = "LordGrimmauld";
+    email = "grimmauld@grimmauld.de";
+    github = "GrimmTheShrimp";
     githubId = 49513131;
-    matrix = "@grimmauld:grimmauld.de";
+    matrix = "@grimmauld:m.grimmauld.de";
   };
   grindhold = {
     name = "grindhold";
