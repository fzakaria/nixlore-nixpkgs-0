From: "Fady Adal" <2masadel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add f64u
Date: Wed, 22 Oct 2025 03:28:18 +0000
Message-ID: <454431.patch.4fc2c49ed0bb@nixpkgs.nixlore.dev>
In-Reply-To: <454431@nixpkgs.nixlore.dev>
References: <454431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454431/commits/4fc2c49ed0bb9fb07350b437a2ad4526c9160057
X-GitHub-Login: f64u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 52b6e7231b96..77caad3bb5d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8157,6 +8157,12 @@
       }
     ];
   };
+  f64u = {
+    email = "me@fadyadal.dev";
+    github = "f64u";
+    githubId = 24705058;
+    name = "Fady Adal";
+  };
   fab = {
     email = "mail@fabian-affolter.ch";
     matrix = "@fabaff:matrix.org";
