From: "Sanfer" <sanferdsouza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add different-error
Date: Mon, 01 Sep 2025 20:03:07 +0000
Message-ID: <439308.patch.ab59693fbc25@nixpkgs.nixlore.dev>
In-Reply-To: <439308@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308/commits/ab59693fbc25401a096d799bfa36bed0187be051
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index abdcc8560077..dac85b602827 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6485,6 +6485,11 @@
     github = "dietmarw";
     githubId = 9332;
   };
+  different-error = {
+    name = "Sanfer D'souza";
+    github = "different-error";
+    githubId = 9338001;
+  };
   different-name = {
     name = "different-name";
     email = "hello@different-name.dev";
