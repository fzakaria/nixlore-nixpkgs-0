From: "Bach Nguyen" <root.bachnc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: add bn
Date: Thu, 24 Jul 2025 05:05:49 +0000
Message-ID: <427964.patch.e245ea17ce8a@nixpkgs.nixlore.dev>
In-Reply-To: <427964@nixpkgs.nixlore.dev>
References: <427964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427964/commits/e245ea17ce8ade15937cab13c2c05051b3563e3d
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 75574e32ca63..61fc37a5d4a0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4088,6 +4088,12 @@
     github = "bmwalters";
     githubId = 4380777;
   };
+  bn = {
+    github = "bn-c";
+    githubId = 149229524;
+    name = "Bach Nguyen";
+    email = "root.bachnc@gmail.com";
+  };
   bnjmnt4n = {
     name = "Benjamin Tan";
     github = "bnjmnt4n";
