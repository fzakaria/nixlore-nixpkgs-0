From: "Skullman-G" <skullmanslashgames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add skullgirl
Date: Sun, 07 Jun 2026 21:25:18 +0000
Message-ID: <529261.patch.a90bb062ab9d@nixpkgs.nixlore.dev>
In-Reply-To: <529261@nixpkgs.nixlore.dev>
References: <529261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529261/commits/a90bb062ab9de8da1fc9163780df6c8699bd6751
X-GitHub-Login: Skullman-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9fa0c9a3cc27..437bfb79ef7a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25560,6 +25560,11 @@
     name = "Sebastian Kowalak";
     matrix = "@scl:tchncs.de";
   };
+  skullgirl = {
+    name = "Skullgirl-(Lady-Bugged)";
+    github = "Skullman-G";
+    githubId = 64651571;
+  };
   skwig = {
     name = "skwig";
     github = "skwig";
